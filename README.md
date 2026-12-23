<p align="center">
  <a href="https://taskveda.github.io/cheeto/">
    <img alt="Cheeto" src="./assets/logo.png?v=2" width="140">
  </a>
</p>

<h1 align="center">Cheeto</h1>
<p align="center"><strong>Say it messy. Get it clean.</strong></p>

<p align="center">
  <a href="https://github.com/taskveda/cheeto/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/taskveda/cheeto?style=flat&color=FFB26B&labelColor=5A2E16&logo=github"></a>
  <a href="https://github.com/taskveda/cheeto/actions"><img alt="CI" src="https://img.shields.io/badge/CI-GitHub_Actions-FFB26B?labelColor=5A2E16&logo=githubactions&logoColor=white"></a>
  <a href="#download-for-mac"><img alt="macOS" src="https://img.shields.io/badge/macOS-supported-FFB26B?labelColor=5A2E16&logo=apple&logoColor=white"></a>
  <a href="#use-on-linux"><img alt="Linux" src="https://img.shields.io/badge/Linux-web%20%2F%20source-EFEADF?labelColor=5A2E16&logo=linux&logoColor=white"></a>
  <a href="#download-for-windows"><img alt="Windows" src="https://img.shields.io/badge/Windows-supported-EFEADF?labelColor=5A2E16&logo=windows&logoColor=white"></a>
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-FFB26B?labelColor=5A2E16"></a>
</p>

<p align="center">
Free, open-source voice-to-text for students and builders.<br/>
Hold a key, speak naturally, and turn your thoughts into clean text you can use anywhere.
</p>

<p align="center">
  <a href="https://taskveda.github.io/cheeto/"><strong>Live Demo</strong></a> ·
  <a href="https://github.com/taskveda/cheeto/releases/download/v0.1.0/Cheeto-mac.zip">Download for Mac</a> ·
  <a href="https://github.com/taskveda/cheeto/releases/tag/v0.1.0">Releases</a>
</p>

<p align="center">
  <img src="./assets/readme/typing.gif" alt="Cheeto demo — speak naturally and get clean text" width="720">
</p>

Typing is the slowest part of working on a computer. You speak about three times faster than you type, but most dictation either writes down every "uh" you say or charges a monthly fee to clean it up.

Cheeto is small and honest. Hold a key, talk, let go — and your messy speech becomes clean, usable text. No Cheeto account. No Cheeto server. Use it in the browser, or as a Mac app with system-wide dictation.

## Why Cheeto

### #1: Your Thoughts Outrun Your Fingers

**The Problem:** You know exactly what you want to say. Then you spend two minutes typing a note, an email, a prompt, or an assignment — and lose the thread halfway through.

**The Fix:** a key you hold.

- **Hold to talk** — press and speak, release to get text.
- **Tap to toggle** — double-tap `Fn` for hands-free dictation (Mac app).
- **Works where you work** — browser demo for quick capture, Mac app for system-wide dictation.

<img src="./assets/readme/hold-fn.jpg" alt="Hold a key to dictate with Cheeto" width="900">

### #2: Dictation Types What You Said, Not What You Meant

**The Problem:** Raw speech-to-text gives you "um so like..." with filler words and messy punctuation.

**The Fix:** cleanup that makes speech usable.

- **Cleaner output** — removes common filler words and tidies your transcript.
- **Missed a text field?** — Cheeto shows a bottom popup so you can copy the transcript.
- **Ready to paste** — notes, assignments, emails, prompts, and messages.

<img src="./assets/readme/everywhere.jpg" alt="Cheeto works across the apps you use" width="900">

<img src="./assets/readme/Main.png" alt="Cheeto cleanup example" width="900">

### #3: Private by Default

**The Problem:** Most voice tools send your audio through their own servers and accounts.

**The Fix:** no middleman.

- **No Cheeto account, no Cheeto server.**
- **Browser speech mode** uses your browser’s speech engine.
- **Whisper mode** uses your own API key (e.g., Groq/OpenAI Whisper).
- You choose the mode. Your data stays under your control.

### #4: Somewhere To Just Write

**The Problem:** Capturing ideas should feel fast and distraction-free.

**The Fix:** speak first, edit second.

<img src="./assets/readme/typewriter.jpg" alt="Turn speech into clean writing with Cheeto" width="900">

## Try it now (no install)

1. Open the live demo: https://taskveda.github.io/cheeto/
2. Use **Chrome/Edge** for the best browser speech support.
3. Hold **Space** (or the mic button) and start speaking.

## Download for Mac

**Download:** [Cheeto for Mac (v0.1.0)](https://github.com/taskveda/cheeto/releases/download/v0.1.0/Cheeto-mac.zip)

1. Download and unzip the file.
2. Move **Cheeto.app** to Applications (or open it from Downloads).
3. If macOS blocks it: right-click **Cheeto** → **Open** → **Open** (or System Settings → Privacy & Security → Open Anyway).
4. Allow **Microphone**, **Accessibility**, and **Input Monitoring** when asked.
5. Open Cheeto Settings and add a free **Groq API key** (https://console.groq.com/keys).
6. Use it: hold `Fn` to talk, or double-tap `Fn` for hands-free dictation.

> Note: the Mac app is ad-hoc signed (not Apple-notarized). First open may require the right-click → Open step.

## Download for Windows

**Download:** [Cheeto for Windows (v0.1.0)](https://github.com/taskveda/cheeto/releases/download/v0.1.0/Cheeto-Windows.exe)

1. Download and open `Cheeto-Windows.exe`.
2. If Windows SmartScreen warns you, click **More info** → **Run anyway**.
3. Allow microphone access when asked.
4. Add your Groq API key in Settings.
5. Use the app hotkey to dictate.

You can also use the web demo in Chrome/Edge: https://taskveda.github.io/cheeto/

## Use on Linux

**Web (recommended now):** open https://taskveda.github.io/cheeto/ in Chrome/Edge, allow mic access, and hold Space to dictate.

**Native (source):** Linux source is in `mac-app/linux/` (see `mac-app/linux/README.md`).

## Run the web demo locally

```bash
git clone https://github.com/taskveda/cheeto.git
cd cheeto
python3 -m http.server 8787
```

Open http://localhost:8787

## For developers

- Web demo: `index.html` (static HTML/CSS/JS)
- Mac app source: `mac-app/` (Swift)
- Auto-updates: the Mac app checks GitHub Releases (`taskveda/cheeto`). Publish a `.dmg` release to ship updates.

## Your data

Cheeto does not run its own backend. Your voice/text is handled by the mode you choose:
- **Browser speech:** handled by your browser’s speech engine.
- **Groq/OpenAI Whisper:** sent to the provider you selected using your API key.

No Cheeto account. No Cheeto tracking. No Cheeto server.

## Star History

If Cheeto saved you some typing, a ⭐ helps the next person find it.

<a href="https://star-history.com/#taskveda/cheeto&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=taskveda/cheeto&type=Date&theme=dark">
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=taskveda/cheeto&type=Date">
    <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=taskveda/cheeto&type=Date" width="600">
  </picture>
</a>

## License

[MIT](LICENSE) © Cheeto contributors.

Built as a rebranded/reimagined project inspired by [Notype](https://github.com/nishant-Tiwari24/notype) (MIT).

---

Made for students who want to get ideas out of their head and onto the page — faster.
