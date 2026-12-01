# The Odyssey — Chilifest website

A static promotional site for our Chilifest ticket packages. It sends visitors to the official checkout on Ticket Tailor. There is no backend, no payments and no accounts on this site.

Flow: custom domain → this site → Ticket Tailor checkout → confirmation.

## Getting started

The only requirement is Python 3, which is preinstalled on macOS. There are no packages to install and no build step.

```sh
git clone <repo-url>
cd <repo-folder>
python3 serve.py
```

Open http://localhost:4173.

Use `serve.py`, not `python3 -m http.server`. The built-in server ignores range requests, and without them Safari won't play the video. `serve.py` also turns off caching, so a refresh always shows your latest edits.

**Test on your phone:** connect it to the same Wi-Fi as your computer and open `http://<your-computer's-local-IP>:4173`. On a Mac, find the IP with `ipconfig getifaddr en0`. Turn off Low Power Mode on iPhone, because it blocks autoplaying video.

## Where to edit things

| To change… | Edit |
|---|---|
| Any text on the page | `dist/index.html` (sections are in page order) |
| Colours, fonts, spacing, layout | `dist/style.css` (colour and font tokens are at the top) |
| The ticket checkout link | find and replace `https://buytickets.at/odysseychilifest2027/2559693` in `dist/index.html` |
| The 2026 photo wall | the `.wall` block in `dist/index.html` and files in `dist/photos/` |
| Video behaviour, sound, which file plays | the "Background film" section of `dist/site.js` |
| Which shots are in the reel | `video-edit/reel-edl.txt`, then run `video-edit/build-reel.sh` |

Dates and ticket details come from the Ticket Tailor page. Check that page before changing them, and don't add prices, locations or policies that aren't published there.

## Working as a team

- Don't commit directly to `main`. Make a branch (`git checkout -b fix-faq-copy`), push it, and open a pull request so someone else can look at it first.
- Preview with `python3 serve.py` on desktop **and** phone before opening a PR.
- Video files are large (11–80 MB each). Only re-encode or commit new ones when you actually change the reel.

## Files

- `dist/`: **the website**. This whole folder is what gets published.
  - `index.html`: page structure and copy.
  - `style.css`: all styling. Breakpoints are at 1050px (tablet) and 760px (phone).
  - `site.js`: mobile menu, header background on scroll, background-film playback and the photo viewer.
  - `media/`: the background reel in several versions (below), plus two still images.
  - `shirt-concept.svg`: illustrative merchandise concept, unused (the merch section shows "Coming soon").
  - `photos/`: DAY 1 photos from Chilifest 2026 and the 2026 shirt.
  - `odyssey-coast.jpg`: original AI-generated ship-and-cliffs image. Unused.
  - `voyage.svg`: earlier artwork, unused.
- `serve.py`: local preview server.
- `video-edit/`: the reel's shot list and the script that rebuilds every video file.
- `ASSETS.md`: where every image and video came from, plus encoding details.

### Background reel versions (`dist/media/`)

| File | Who gets it |
|---|---|
| `odyssey-reel-4k-av1.mp4`: 3840×2160 AV1, about 41 MB | Big or Retina screens whose browser decodes AV1 smoothly (current Chrome, Edge and Firefox, and Safari on newer Apple chips) |
| `odyssey-reel-4k-hevc.mp4`: 3840×2160 HEVC, about 52 MB | Big or Retina screens without smooth AV1 (most Safari, older Macs) |
| `odyssey-reel-1080.mp4`: 1920×1080 H.264, about 21 MB | 1080p screens, and the fallback for either 4K file |
| `odyssey-reel-portrait-hq.mp4`: 1296×2160 H.264, about 38 MB | Portrait phones and tablets |
| `odyssey-reel-portrait.mp4`: 648×1080 H.264, about 10 MB | Phone fallback |
| `odyssey-reel-poster.jpg`, `odyssey-still.jpg` | Shown while the video loads, and to reduced-motion or data-saver visitors |

## Background film behaviour

- A 57-second reel of 27 bright, high-energy shots, set to the loudest continuous stretch of the film's soundtrack.
- It starts muted, because browsers block autoplay with sound. The sound button in the header fades the music in and out. On phones it's the bars icon next to the menu.
- While muted, it plays only when a see-through film section is on screen. With sound on, it keeps playing as you scroll. **Pause film** in the hero stops it completely.
- **Stall fallback:** if the first frame takes over 4s, any one stall lasts over 2.5s, or stalls add up to more than 3s, the player switches to the lighter file at the same timestamp, keeping the sound setting.
- Reduced-motion and data-saver visitors see a still image, and the video never downloads.
- The page never waits for the video. Text and buttons load first, and the video streams in behind them.

## Not yet decided

Merch design, sizing and release date, package contents, event location on the site, transfer and refund policies, and the domain.

## Hosting (planned, not set up)

Nothing is deployed from this repo yet. The old Codex preview (`chilifest-odyssey-draft…chatgpt.site`) shows an earlier version and doesn't update.

The proposed plan:
- **Domain:** registered through Cloudflare's domain service.
- **Site:** `dist/` deployed on Cloudflare Pages (free, with HTTPS).
- **Videos:** stored in Cloudflare R2, because Pages caps individual files at 25 MB and several reel files are larger. After uploading, point the paths in `MEDIA` (top of the film section in `site.js`) at the R2 URLs.
