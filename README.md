# YouTube Downloader for Bale — refreshed package

This package keeps the supplied bot's original and Pro extension handlers in one `bot.py`, including search, Shorts, channel lookup, trending, video/audio download, quality selection, history, favorites, settings, direct HTTPS media, playlists, captions, thumbnails, trimming, conversion, summaries, channel watch, VIP and owner tools.

## Deploy on Render

1. Replace the repository files with this package.
2. Keep the service as a **Docker Web Service** if using the included free-tier Blueprint.
3. Set `BALE_BOT_TOKEN` in Render Environment. `YOUTUBE_API_KEY` enables YouTube Data API features; some features remain unavailable without it. Keep any existing AI key and AI settings unchanged.
4. Deploy. The process binds the HTTP health server to `0.0.0.0:$PORT` and exposes `/health`; Bale long polling runs in a background thread.

## Environment

See `.env.example`. Do not put real tokens or API keys in GitHub. `OWNER_ID` defaults to `955311935`.

## Local run

```bash
python -m pip install -r requirements.txt
# Install FFmpeg separately on your OS
export BALE_BOT_TOKEN='YOUR_NEW_TOKEN'
python bot.py
```

## Downloader update

- The Docker build installs stable `yt-dlp` release `2026.12.06` and prints its version in build logs. Updating `requirements.txt` forces the dependency layer to rebuild.
- YouTube sign-in / anti-bot responses are now explained as access restrictions instead of incorrectly implying that updating yt-dlp always fixes them.

## Important limitations

- This code does not bypass YouTube bot checks, authentication, age restrictions, region restrictions, or other platform controls. A `Sign in to confirm you're not a bot` response can still occur; yt-dlp upgrades alone cannot guarantee access. Use only content you own or are authorized to download and comply with platform terms.
- Render Free services can sleep and have no persistent disk. The included `/tmp` SQLite database and temporary media can be lost when the service restarts or redeploys. Continuous operation and durable history require an appropriate paid worker or persistent storage plan.
- Live Bale message delivery, media upload limits, YouTube extraction, AI provider responses, and third-party API quotas require live credentials and cannot be verified by offline tests.
- Keep the existing AI environment variables untouched when replacing files.
