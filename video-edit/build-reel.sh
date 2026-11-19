#!/bin/zsh
# Rebuilds every background-reel file from the 4K source.
# Edit reel-edl.txt (source start, duration, label) to change shots; AUDIO_START picks the music section.
# Usage: ./video-edit/build-reel.sh "/path/to/The Beauty of The Odyssey.mp4"     (takes about 15-20 minutes)
set -e
SRC="$1"; HERE=${0:A:h}; OUT=$HERE/../dist/media
AUDIO_START=262.0
LEN=$(awk '{s+=$2}END{print s}' $HERE/reel-edl.txt)
args=(); fc=""; i=0
while read t d name; do args+=(-ss $t -t $d -i "$SRC"); fc+="[$i:v]fps=24,setsar=1,format=yuv420p[v$i];"; i=$((i+1)); done < $HERE/reel-edl.txt
cat_in=""; for j in $(seq 0 $((i-1))); do cat_in+="[v$j]"; done
fc+="${cat_in}concat=n=$i:v=1:a=0,fade=t=in:st=0:d=1.2,fade=t=out:st=$((LEN-1.4)):d=1.4,split=5[k1][k2][k3][k4][k5];"
fc+="[k3]crop=1296:2160[port];[k4]scale=1920:1080:flags=lanczos[hd];[k5]crop=1296:2160,scale=648:1080:flags=lanczos[portsm];"
fc+="[$i:a]afade=t=in:st=0:d=1.5,afade=t=out:st=$((LEN-2.5)):d=2.5,asplit=5[a1][a2][a3][a4][a5]"
X264="-c:v libx264 -preset slow -tune film -pix_fmt yuv420p -profile:v high"
ffmpeg -hide_banner -v error -y "${args[@]}" -ss $AUDIO_START -t $LEN -i "$SRC" -filter_complex "$fc" \
  -map "[k1]" -map "[a1]" -t $LEN -c:v libx265 -preset medium -crf 23 -x265-params "vbv-maxrate=7000:vbv-bufsize=14000:log-level=error" -tag:v hvc1 -pix_fmt yuv420p -c:a aac -b:a 160k -movflags +faststart $OUT/odyssey-reel-4k-hevc.mp4 \
  -map "[k2]" -map "[a2]" -t $LEN -c:v libsvtav1 -preset 6 -crf 32 -g 240 -svtav1-params mbr=6000 -c:a aac -b:a 160k -movflags +faststart $OUT/odyssey-reel-4k-av1.mp4 \
  -map "[port]" -map "[a3]" -t $LEN ${=X264} -crf 21 -maxrate 5M -bufsize 10M -level 5.1 -c:a aac -b:a 160k -movflags +faststart $OUT/odyssey-reel-portrait-hq.mp4 \
  -map "[hd]" -map "[a4]" -t $LEN ${=X264} -crf 21 -maxrate 1800k -bufsize 3600k -c:a aac -b:a 128k -movflags +faststart $OUT/odyssey-reel-1080.mp4 \
  -map "[portsm]" -map "[a5]" -t $LEN ${=X264} -crf 22 -maxrate 1000k -bufsize 2000k -c:a aac -b:a 96k -movflags +faststart $OUT/odyssey-reel-portrait.mp4
ffmpeg -v error -y -ss 2.6 -i $OUT/odyssey-reel-1080.mp4 -frames:v 1 -q:v 3 $OUT/odyssey-reel-poster.jpg
ffmpeg -v error -y -ss 21.6 -i $OUT/odyssey-reel-4k-hevc.mp4 -frames:v 1 -vf scale=1920:-2 -q:v 3 $OUT/odyssey-still.jpg
ls -la $OUT
