#!/bin/zsh
# Rebuilds every background-reel file from the 4K sources.
# reel-edl.txt columns: source (B = Beauty compilation, T = trailer), start, duration,
#   portrait crop centre (0-1 across the frame), label.
# Usage: ./video-edit/build-reel.sh "/path/to/The Beauty of The Odyssey.mp4" "/path/to/Official Countdown Trailer.mp4"
set -e
B="$1"; T="$2"; HERE=${0:A:h}; OUT=$HERE/../dist/media
AUDIO_START=190.0          # loudest, most driving stretch of the Beauty soundtrack
TMP=${REEL_TMP:-$(mktemp -d)}; mkdir -p $TMP
# The sources are graded dim (whites top out around 60%). This lifts them back to daylight.
GRADE="format=gbrp12le,curves=m='0/0 0.12/0.13 0.4/0.56 0.62/0.86 0.78/0.98 1/1',format=yuv444p12le,eq=saturation=1.28"
i=0; : > $TMP/land.txt; : > $TMP/port.txt
while read src t d x name; do
  n=$(printf %02d $i)
  if [[ $src == T ]]; then in="$T"; pre="crop=2860:1608,scale=3840:2160:flags=lanczos,"; else in="$B"; pre=""; fi   # the trailer is letterboxed
  ffmpeg -nostdin -v error -y -ss $t -t $d -i "$in" -an -filter_complex \
    "[0:v]${pre}setsar=1,setpts=PTS-STARTPTS,fps=24,$GRADE,format=yuv420p10le,split[l][p];[p]crop=1296:2160:min(max(iw*$x-648\,0)\,iw-1296):0[po]" \
    -map "[l]" -c:v libx264 -preset ultrafast -crf 10 $TMP/l$n.mkv -map "[po]" -c:v libx264 -preset ultrafast -crf 10 $TMP/p$n.mkv
  echo "file 'l$n.mkv'" >> $TMP/land.txt; echo "file 'p$n.mkv'" >> $TMP/port.txt; i=$((i+1))
done < $HERE/reel-edl.txt
for k in land port; do ffmpeg -nostdin -v error -y -f concat -safe 0 -i $TMP/$k.txt -c copy $TMP/$k.mkv; done
LEN=$(ffprobe -v error -show_entries format=duration -of csv=p=0 $TMP/land.mkv)
ffmpeg -nostdin -v error -y -ss $AUDIO_START -t $LEN -i "$B" -vn -af "afade=t=in:st=0:d=0.8,afade=t=out:st=$((LEN-1.5)):d=1.5" $TMP/a.wav
enc() { ffmpeg -nostdin -v error -y -i $TMP/$1.mkv -i $TMP/a.wav -map 0:v -map 1:a -c:a aac -movflags +faststart -sws_dither ed "${@:3}" $TMP/$2.mp4; }
X264=(-c:v libx264 -preset slow -pix_fmt yuv420p -profile:v high)
enc land odyssey-reel-1080 -vf scale=1920:1080:flags=lanczos $X264 -crf 21 -maxrate 2800k -bufsize 5600k -b:a 128k
enc port odyssey-reel-portrait -vf scale=648:1080:flags=lanczos $X264 -crf 22 -maxrate 1300k -bufsize 2600k -b:a 96k
enc port odyssey-reel-portrait-hq $X264 -crf 21 -maxrate 5M -bufsize 10M -level 5.1 -b:a 160k
enc land odyssey-reel-4k-hevc -c:v libx265 -preset medium -crf 23 -x265-params "vbv-maxrate=7000:vbv-bufsize=14000:log-level=error" -tag:v hvc1 -pix_fmt yuv420p -b:a 160k
enc land odyssey-reel-4k-av1 -pix_fmt yuv420p -c:v libsvtav1 -preset 6 -crf 32 -g 240 -svtav1-params mbr=6000 -b:a 160k
ffmpeg -nostdin -v error -y -i $TMP/odyssey-reel-1080.mp4 -frames:v 1 -q:v 3 $TMP/odyssey-reel-poster.jpg
ffmpeg -nostdin -v error -y -ss 3.4 -i $TMP/odyssey-reel-4k-hevc.mp4 -frames:v 1 -vf scale=2560:-2 -q:v 3 $TMP/odyssey-still.jpg
mv $TMP/odyssey-*.(mp4|jpg) $OUT/
ls -la $OUT
