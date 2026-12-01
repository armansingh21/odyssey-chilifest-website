# Asset provenance

## Background film — `dist/media/odyssey-reel-*.mp4`, `odyssey-reel-poster.jpg`, `odyssey-still.jpg`

**Source:** `~/The Beauty of The Odyssey [FfJgVNgxk2k].mp4`, a 5:54 compilation of scenes from Christopher Nolan's *The Odyssey* (Universal Pictures), downloaded from YouTube.

**Edit:** a 57-second reel of 27 bright wide shots, graded brighter because the source is dim. Nearly all come from the compilation above; the whirlpool is from the official countdown trailer. Audio is the compilation's soundtrack from 3:10. The shot list is in `video-edit/reel-edl.txt`.

**Encoding:** `video-edit/build-reel.sh` cuts directly from the 4K source and writes every version in one pass:

| File | Size | Video | Audio |
|---|---|---|---|
| odyssey-reel-4k-av1.mp4 | 3840×2160 | AV1, about 5.5 Mbps (41 MB) | AAC 160k |
| odyssey-reel-4k-hevc.mp4 | 3840×2160 | HEVC (hvc1), about 7 Mbps (52 MB) | AAC 160k |
| odyssey-reel-1080.mp4 | 1920×1080 | H.264, about 2.8 Mbps (21 MB) | AAC 128k |
| odyssey-reel-portrait-hq.mp4 | 1296×2160 | H.264, about 5 Mbps (38 MB) | AAC 160k |
| odyssey-reel-portrait.mp4 | 648×1080 | H.264, about 1.3 Mbps (10 MB) | AAC 96k |

All are `faststart`, so playback begins after the first few hundred KB.

## `dist/photos/`

Photos from "DAY 1", Chilifest 2026, by Ryan Rodriguez (shared Lightroom album). Metadata was stripped when the web versions were made.

## `dist/odyssey-coast.jpg` (not currently used)

Original concept image made with an image-generation tool. It isn't a film still.

Prompt: cinematic full-width website hero photograph, landscape 16:9. Original photorealistic epic ancient Greek sea voyage scene: one distant archaic Greek wooden sailing ship with a single weathered square sail on a vast dark Aegean sea, immense rugged Mediterranean island cliffs on the right, low overcast sky, mist and sea spray. Wide cinematic 35mm composition, ship small and right of center, left half open dark ocean and sky for website text. Desaturated charcoal, slate blue, gray stone, subtle warm sunlight on the cliff edge. Analog film grain. No text, logos, watermark, illustration, sun disc, or modern boats or buildings.

## `dist/shirt-concept.svg`, `dist/voyage.svg`

Hand-drawn SVG illustrations created for this project.

## Quotations

Both quotes are Odysseus's lines from Nolan's *The Odyssey* (2026), worded as on Wikiquote, which is a fan transcript. The second is shortened.
