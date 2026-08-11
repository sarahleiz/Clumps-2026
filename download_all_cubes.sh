#!/bin/bash

#second download method (bash script)

# 1. Define the destination folder name
TARGET_DIR="practice_download"

# 2. Create the folder if it doesn't exist yet
mkdir -p "$TARGET_DIR"

echo "Starting bulk MaNGA download from targets.txt..."
echo "--------------------------------------------"

# 3. Read every Plate-IFU ID from targets.txt one by one
for plateifu in $(cat targets.txt); do
    
    # Split the Plate ID out (extracts everything before the hyphen)
    # e.g., "10213-3703" becomes "10213"
    plate="${plateifu%%-*}"
    
    # Construct the standardized SDSS URL template
    URL="https://data.sdss.org/sas/dr17/manga/spectro/redux/v3_1_1/${plate}/stack/manga-${plateifu}-LOGCUBE.fits.gz"
    
    echo "Downloading target: manga-${plateifu}-LOGCUBE.fits.gz"
    
    # Run wget using the -P path flag to send it straight to your folder
    wget -c -P "$TARGET_DIR" "$URL"
    
    echo "Finished: $plateifu"
    echo "--------------------------------------------"
done

echo "All downloads are complete!"
