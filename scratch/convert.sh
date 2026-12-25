#!/bin/sh

convert() {
	input="$1"
	output="$2"

	# ffmpeg -i "$input" -vf vidstabdetect=shakiness=10:accuracy=15 -f null -
	# ffmpeg -i "$input" -vf vidstabtransform=zoom=5:smoothing=30 -preset slow -tune film -crf 20 -an "$output"
	# ffmpeg -i "$input" -filter:v "crop=1920:1080:0:180" -filter:v "fps=fps=25" "$output"
	ffmpeg -i "$input" -vf "crop=1920:1080:0:180" -r 25 "$output"
}

while [ $# -gt 0 ]; do
    convert $1 $1-fix.mp4
	shift
done
