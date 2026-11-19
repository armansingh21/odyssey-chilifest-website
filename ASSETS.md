# Asset provenance

## Background film — `dist/media/odyssey-reel-*.mp4`, `odyssey-reel-poster.jpg`, `odyssey-still.jpg`

**Source:** `~/The Beauty of The Odyssey [FfJgVNgxk2k].mp4`, a 5:54 compilation of scenes from Christopher Nolan's *The Odyssey* (Universal Pictures), downloaded from YouTube.

**⚠️ Rights:** This footage and its soundtrack (the film's score) are copyrighted material. We don't own it, and neither did the uploader. It's fine for a private design draft. Before the site goes public, especially since it promotes paid ticket sales, do one of the following:
- get permission or a licence, or
- replace it with footage you own, such as your own drone or beach shots, AI-generated clips, or licensed stock (Pexels, Artgrid, Storyblocks).

If you don't, the host or domain can receive a takedown notice. The site doesn't use the film's logo, title treatment or studio branding, and the footer says the event isn't affiliated with any film studio.

**Edit:** a 91-second highlight reel of 25 shots taken from across the source (open sea, ships, the horse, fortress, armies, Troy, storm and fire). Actor close-ups and the black gaps were left out. The shot list, with source timestamps, is in `video-edit/reel-edl.txt`. The audio is the source's own soundtrack from 4:22 to 5:53, the final movement, with fades at both ends so the loop is seamless.

**Encoding:** `video-edit/build-reel.sh` cuts directly from the 4K source and writes every version in one pass:

| File | Size | Video | Audio |
|---|---|---|---|
| odyssey-reel-4k-av1.mp4 | 3840×2160 | AV1, about 3.9 Mbps (45 MB) | AAC 160k |
| odyssey-reel-4k-hevc.mp4 | 3840×2160 | HEVC (hvc1), about 5 Mbps (57 MB) | AAC 160k |
| odyssey-reel-1080.mp4 | 1920×1080 | H.264, about 1.8 Mbps (20 MB) | AAC 128k |
| odyssey-reel-portrait-hq.mp4 | 1296×2160 | H.264, about 4.2 Mbps (48 MB) | AAC 160k |
| odyssey-reel-portrait.mp4 | 648×1080 | H.264, about 1 Mbps (11 MB) | AAC 96k |

All are `faststart`, so playback begins after the first few hundred KB.

## `dist/odyssey-coast.jpg` (not currently used)

Original concept image made with an image-generation tool. It isn't a film still. It can serve as a rights-clear poster or fallback if the film footage is removed.

Prompt: cinematic full-width website hero photograph, landscape 16:9. Original photorealistic epic ancient Greek sea voyage scene: one distant archaic Greek wooden sailing ship with a single weathered square sail on a vast dark Aegean sea, immense rugged Mediterranean island cliffs on the right, low overcast sky, mist and sea spray. Wide cinematic 35mm composition, ship small and right of center, left half open dark ocean and sky for website text. Desaturated charcoal, slate blue, gray stone, subtle warm sunlight on the cliff edge. Analog film grain. No text, logos, watermark, illustration, sun disc, or modern boats or buildings.

## `dist/shirt-concept.svg`, `dist/voyage.svg`

Hand-drawn SVG illustrations created for this project.

## Quotation

The interlude quotes the opening line of Homer's *Odyssey* in Samuel Butler's 1900 translation, which is in the public domain.
