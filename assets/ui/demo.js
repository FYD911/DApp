(() => {
  "use strict";

  const page = (id) => document.getElementById("page-" + id);
  const go = (id) => { location.hash = id; };

  // Local responses are deterministic so the same demo works offline.
  const demo = {
    code: "481526",
    replies: [
      "That sounds lovely! What did you have in mind?",
      "I'd love to hear more.",
      "Let's keep chatting and see what works for both of us."
    ]
  };

  const codePage = page("ON-05");
  const digits = [...codePage.querySelectorAll(".otp")];
  const codeHint = codePage.querySelector("main > p:last-child");
  codeHint.textContent = "Demo code: " + demo.code;
  codeHint.setAttribute("aria-live", "polite");
  const verify = document.createElement("button");
  verify.className = "demo-button";
  verify.type = "button";
  verify.textContent = "Verify demo code";
  codePage.querySelector("a.primary").before(verify);
  verify.onclick = () => {
    if (digits.map((digit) => digit.value).join("") === demo.code) {
      codeHint.textContent = "Demo code: " + demo.code;
      go("ON-21");
    } else {
      codeHint.textContent = "Enter the six-digit demo code " + demo.code + ".";
    }
  };
  codePage.addEventListener("keydown", (event) => {
    if (event.key === "Enter" && event.target.classList.contains("otp")) {
      event.preventDefault();
      verify.click();
    }
  });

  const chat = page("CH-02");
  const composer = chat.querySelector("#msg");
  const send = chat.querySelector('[aria-label="Send"]');
  const thread = document.createElement("div");
  thread.className = "demo-thread";
  thread.setAttribute("role", "log");
  chat.querySelector("main").append(thread);
  let sent = 0;

  function appendMessage(text, reply) {
    const message = document.createElement("p");
    message.className = reply ? "demo-message reply" : "demo-message";
    message.textContent = text;
    thread.append(message);
    message.scrollIntoView({block: "nearest"});
  }

  function sendMessage() {
    const message = composer.value.trim();
    if (!message) return;
    composer.value = "";
    appendMessage(message, false);
    appendMessage(demo.replies[sent % demo.replies.length], true);
    sent++;
  }

  send.addEventListener("click", (event) => {
    event.preventDefault();
    event.stopPropagation();
    sendMessage();
  });
  composer.addEventListener("keydown", (event) => {
    if (event.key === "Enter" && !event.isComposing) {
      event.preventDefault();
      sendMessage();
    }
  });
  composer.maxLength = 1000;

  const welcome = page("ON-01");
  const start = welcome.querySelector('a[href="#ON-04"]');
  const explore = document.createElement("button");
  explore.type = "button";
  explore.className = "demo-button";
  explore.textContent = "Explore demo";
  explore.onclick = () => go("DS-01");
  start.after(explore);
})();
