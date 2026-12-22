<p align="center">
  <img src="assets/logo.png?v=2" alt="Cheeto logo" width="140" />
</p>

<h1 align="center">Cheeto</h1>

<p align="center"><strong>Say it messy. Get it clean.</strong></p>

<p align="center">
Free, open-source voice-to-text for students and builders.<br/>
Hold a key, speak naturally, and turn your thoughts into clean text you can use anywhere.
</p>

<p align="center">
  <a href="https://taskveda.github.io/cheeto/">Live Demo</a> ·
  <a href="https://github.com/taskveda/cheeto/releases/download/v0.1.0/Cheeto-mac.zip">Download for Mac</a> ·
  <a href="https://github.com/taskveda/cheeto/releases/tag/v0.1.0">Releases</a>
</p>

---

Cheeto helps you capture ideas at the speed of speech. Instead of losing momentum while typing, just talk and get a clean draft ready for notes, assignments, emails, prompts, and messages.

## Why Cheeto

- **Hold to talk** — press and speak, release to get text.
- **Cleaner output** — removes common filler words and tidies your transcript.
- **Works in the browser** — try the demo instantly, no install needed.
- **Mac app** — system-wide dictation with `Fn` hold or double-tap `Fn`.
- **Missed a text field?** — Cheeto shows a bottom popup so you can copy the transcript.
- **Private by default** — no Cheeto account, no Cheeto server. Browser mode uses your browser’s speech engine; Whisper mode uses your own API key.
- **Free & open source** — use it, learn from it, and make it your own.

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

## Privacy

Cheeto does not run its own backend. Your voice/text is handled by the mode you choose:
- **Browser speech:** handled by your browser’s speech engine.
- **Groq/OpenAI Whisper:** sent to the provider you selected using your API key.

## License & attribution

Built as a rebranded/reimagined project inspired by [Notype](https://github.com/nishant-Tiwari24/notype) (MIT). See source files for license details.

---

Made for students who want to get ideas out of their head and onto the page — faster.
