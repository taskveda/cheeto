# Cheeto

**Say it messy. Get it clean.**

Cheeto is a free, open-source voice-to-text app that helps you turn speech into clean, ready-to-use text. It’s built for students and anyone who thinks faster than they type — hold a key, talk naturally, and Cheeto gives you polished text you can paste into assignments, emails, notes, or prompts.

🌐 **Live demo:** https://taskveda.github.io/cheeto/  
📦 **Download (Mac):** https://taskveda.github.io/cheeto/downloads/Cheeto-mac.zip

## Why Cheeto

- **Hold to talk** — press and speak, release to get text.
- **Cleaner output** — removes common filler words and tidies your transcript.
- **Works in the browser** — try the demo instantly, no install needed.
- **Mac app** — system-wide dictation with `Fn` hold or double-tap `Fn`.
- **Private by default** — no Cheeto account, no Cheeto server. Browser mode uses your browser’s speech engine; Whisper mode uses your own API key.
- **Free & open source** — use it, learn from it, and make it your own.

## Try it now (no install)

1. Open the live demo: https://taskveda.github.io/cheeto/
2. Use **Chrome/Edge** for the best browser speech support.
3. Hold **Space** (or the mic button) and start speaking.

## Download for Mac

1. Download [Cheeto for Mac](https://taskveda.github.io/cheeto/downloads/Cheeto-mac.zip).
2. Unzip and open **Cheeto**.
3. Allow **Microphone** and **Accessibility** permissions when macOS asks.
4. Add your transcription API key in Settings (Groq/OpenAI) if needed.

**Shortcuts**
- Hold `Fn` — hold-to-talk
- Double-tap `Fn` — hands-free dictation

> Note: the Mac app is currently ad-hoc signed (not Apple-notarized). On first open, you may need to right-click → **Open** or allow it in **System Settings → Privacy & Security**.

## Windows

Windows build is coming soon. For now, Windows users can use the [web demo](https://taskveda.github.io/cheeto/) in Chrome/Edge.

## Run the web demo locally

```bash
git clone https://github.com/taskveda/cheeto.git
cd cheeto
python3 -m http.server 8787
```

Open http://localhost:8787

## For developers

- Web demo: `index.html` (static HTML/CSS/JS)
- Mac app source: `~/cheeto-mac` (Swift, built from an MIT-licensed Notype base and rebranded)
- Auto-updates: the Mac app checks GitHub Releases (`taskveda/cheeto`). Publish a `.dmg` release to ship updates.

## Privacy

Cheeto does not run its own backend. Your voice/text is handled by the mode you choose:
- **Browser speech:** handled by your browser’s speech engine.
- **Groq/OpenAI Whisper:** sent to the provider you selected using your API key.

## License & attribution

Built as a rebranded/reimagined project inspired by [Notype](https://github.com/nishant-Tiwari24/notype) (MIT). See source files for license details.

---

Made for students who want to get ideas out of their head and onto the page — faster.
