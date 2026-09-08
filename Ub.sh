#!/bin/sh

# 1. Echo "Happy UB Day" 50 times using a loop
i=1
while [ $i -le 50 ]; do
    echo "Happy UB Day"
    i=$((i + 1))
done

# 2. Define target video URL and destination folder
VIDEO_URL="https://cdn.stoatusercontent.com/attachments/TRWRZI7TPtrGakzKmcBoXVlHptLE1tEZMVI1LLboRj/Project_09-08_SD 360p_MEDIUM_FR30.mp4"
DEST_DIR="/mnt/sdcard/Videos"

# Create the videos directory if it doesn't already exist
mkdir -p "$DEST_DIR"

# 3. Download the MP4 file
echo "Downloading video..."
curl -L "$VIDEO_URL" -o "$DEST_DIR/ub_day.mp4"

# 4. Play the video using the OnionOS built-in video player / ffplay backend
echo "Playing video..."
ffplay "$DEST_DIR/ub_day.mp4"
