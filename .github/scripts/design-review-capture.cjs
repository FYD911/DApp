const assert = require('node:assert/strict');
const fs = require('node:fs/promises');
const path = require('node:path');
const { chromium } = require('playwright');
const { PNG } = require('pngjs');

const viewport = { width: 390, height: 844 };
const designCss = `
  .sidebar, .stage-top, .stage-footer, .notice { display: none !important; }
  html, body, .workspace, .stage { margin: 0 !important; padding: 0 !important;
    width: 100% !important; height: 100% !important; overflow: hidden !important; }
  .workspace, .stage { display: block !important; }
  .viewport { width: 100% !important; height: 100% !important; min-height: 0 !important;
    max-width: none !important; border-radius: 0 !important; box-shadow: none !important; }
`;

async function screenshot(page) {
  await page.bringToFront();
  for (let attempt = 0; ; attempt++) {
    // Let Chromium submit a new frame before asking the compositor to capture it.
    await page.evaluate(() => new Promise(resolve => {
      requestAnimationFrame(() => requestAnimationFrame(resolve));
    }));
    try {
      return await page.screenshot({ animations: 'disabled' });
    } catch (error) {
      if (attempt === 3 || !String(error.message).includes('Unable to capture screenshot')) throw error;
      await page.waitForTimeout(250 * (attempt + 1));
    }
  }
}

async function captureDesign(page, base, id) {
  await page.goto(new URL(`index.html#${id}`, base).href);
  await page.addStyleTag({ content: designCss });
  await page.locator(`#page-${id}`).waitFor({ state: 'visible' });
  await page.evaluate(() => document.fonts.ready.then(() => undefined));
  return screenshot(page);
}

async function captureApp(page, base, id) {
  const fragment = id === 'Splash' ? '#/' : `#/onboarding/${id.toLowerCase()}`;
  await page.goto(new URL(fragment, base).href);
  await page.waitForFunction(() => window.designReviewFirstFrame === true);
  if (id === 'Splash') {
    // Let the entrance finish before the splash timer opens Welcome.
    await page.waitForTimeout(1150);
  } else {
    await page.waitForLoadState('networkidle');
  }
  const hash = new URL(page.url()).hash;
  assert.ok(hash === fragment || (id === 'Splash' && hash === ''),
    `Unexpected Flutter route for ${id}: ${hash}`);
  return screenshot(page);
}

function join(left, right) {
  const design = PNG.sync.read(left);
  const app = PNG.sync.read(right);
  for (const image of [design, app]) {
    assert.equal(image.width, viewport.width * 2);
    assert.equal(image.height, viewport.height * 2);
  }
  const result = new PNG({ width: design.width + app.width, height: design.height });
  PNG.bitblt(design, result, 0, 0, design.width, design.height, 0, 0);
  PNG.bitblt(app, result, 0, 0, app.width, app.height, design.width, 0);
  return PNG.sync.write(result);
}

async function main() {
  const [list, output, designBase, appBase] = process.argv.slice(2);
  const screens = (await fs.readFile(list, 'utf8')).trim().split(/\s+/).filter(Boolean);
  await fs.mkdir(output, { recursive: true });
  if (!screens.length) {
    await fs.writeFile(path.join(output, 'README.txt'), 'No supported screens changed in this pull request.\n');
    return;
  }
  const browser = await chromium.launch({
    ...(process.env.CHROMIUM_PATH
      ? { executablePath: process.env.CHROMIUM_PATH }
      : { channel: 'chromium' }),
  });
  try {
    const failures = [];
    for (const id of screens) {
      assert.match(id, /^(?:ON-\d{2}|Splash)$/);
      const context = await browser.newContext({
        viewport, deviceScaleFactor: 2, isMobile: true, hasTouch: true,
        reducedMotion: id === 'Splash' ? 'no-preference' : 'reduce',
      });
      try {
        const design = await context.newPage();
        const designImage = await captureDesign(design, designBase, id);
        await design.close();

        const app = await context.newPage();
        await app.addInitScript(() => {
          window.addEventListener('flutter-first-frame', () => {
            window.designReviewFirstFrame = true;
          }, { once: true });
        });
        const appImage = await captureApp(app, appBase, id);
        await fs.writeFile(path.join(output, `${id}.png`), join(designImage, appImage));
        console.log(`Captured ${id}`);
      } catch (error) {
        failures.push(id);
        console.error(`Could not capture ${id}:`, error);
      } finally {
        await context.close();
      }
    }
    if (failures.length) throw new Error(`Capture failed for ${failures.join(', ')}`);
  } finally {
    await browser.close();
  }
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
