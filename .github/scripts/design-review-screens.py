"""Select screenshot routes from a PR's changed files and design sections."""

import argparse
from pathlib import Path
import re
import subprocess

DESIGN = "design/Dating-to-Marry-Master-385-Animated-Views.html"
CATALOG = "lib/data/mock/onboarding_catalog.dart"
SECTION = re.compile(
    r'<section\b[^>]*\bid=["\']page-(ON-\d{2}|Splash)["\'][^>]*>.*?</section>',
    re.DOTALL,
)
ENTRY = re.compile(r'^  ["\'](ON-\d{2})["\']:\s*OnboardingScreen\(', re.MULTILINE)
SCREEN_FILE = re.compile(r"lib/features/onboarding/screens/on_(\d{2})(?:_|\.)")
SHARED_PREFIXES = ("lib/core/", "lib/data/", "assets/")
SHARED_FILES = {"lib/app.dart", "lib/main.dart", "pubspec.yaml", "pubspec.lock"}


def git(*args):
    return subprocess.check_output(["git", *args]).decode()


def at_revision(revision, filename):
    result = subprocess.run(
        ["git", "show", f"{revision}:{filename}"], capture_output=True, text=True
    )
    return result.stdout if result.returncode == 0 else ""


def catalog_entries(source):
    matches = list(ENTRY.finditer(source))
    return {
        match[1]: source[match.start():matches[index + 1].start()]
        if index + 1 < len(matches)
        else source[match.start():]
        for index, match in enumerate(matches)
    }


def design_sections(source):
    return {m[1]: m[0] for m in SECTION.finditer(source)}


def changed_ids(before, after):
    return {key for key in before.keys() | after.keys() if before.get(key) != after.get(key)}


def select(base):
    files = set(git("diff", "--no-renames", "--name-only", "-z", base, "HEAD").split("\0"))
    design = Path(DESIGN).read_text()
    catalog = Path(CATALOG).read_text()
    sections = design_sections(design)
    routes = set(catalog_entries(catalog))
    supported = (routes | {"Splash"}) & sections.keys()
    selected = set()

    for filename in files:
        if match := SCREEN_FILE.match(filename):
            selected.add(f"ON-{match[1]}")
        elif filename == "lib/features/onboarding/splash_page.dart":
            selected.add("Splash")
        elif filename == CATALOG:
            selected.update(changed_ids(catalog_entries(at_revision(base, CATALOG)), catalog_entries(catalog)))
        elif filename == DESIGN:
            previous = at_revision(base, DESIGN)
            selected.update(changed_ids(design_sections(previous), sections))
            if SECTION.sub("", previous) != SECTION.sub("", design):
                selected.update(supported)
        elif filename in SHARED_FILES or filename.startswith((*SHARED_PREFIXES, "lib/features/onboarding/")):
            selected.update(supported)

    return sorted(selected & supported)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base", required=True)
    args = parser.parse_args()
    for screen in select(args.base):
        print(screen)
