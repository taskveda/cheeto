# Cheeto

Cheeto is a voice-to-text app.

- **Web demo:** open `index.html` or run `python3 -m http.server 8787`
- **Mac app:** native menu-bar app (hold Fn / double-tap Fn to dictate)

## Run locally

```bash
python3 -m http.server 8787
```

Then open http://localhost:8787

## Mac app

Download `downloads/Cheeto-mac.zip`, unzip, and open Cheeto.
Grant Microphone and Accessibility permissions when macOS asks.

## Notes

- Browser speech mode works in Chrome/Edge without an API key.
- Groq/OpenAI Whisper mode can be configured in Settings.
- Auto-update checks GitHub Releases (configure `releasesRepo` in `Sources/UpdateManager.swift`).
