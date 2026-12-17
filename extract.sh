#!/bin/bash

# Save the first input as the archive file name
ARCHIVE=$1
# Remove the file extension to get the original file name
FILE="${ARCHIVE%.*}"
# Save the second input as the hash file name
HASH=$2

# Check if the archive file exists
if [[ ! -f $ARCHIVE ]]; then
    # Print an error if the archive is not found
    echo "ERROR: archive does not exist: $ARCHIVE"
    # Stop the script
    exit 1
fi

# Check if the hash file exists
if [[ ! -f $HASH ]]; then
    # Print an error if the hash file is not found
    echo "ERROR: hash does not exist: $HASH"
    #exit 1
fi

# Check if the archive ends with .gz
if [[ "$ARCHIVE" == *.gz ]]; then
    # Print a message and decompress using gunzip
    echo "decompressing with gzip"
    gunzip $ARCHIVE
# Check if the archive ends with .xz
elif [[ "$ARCHIVE" == *.xz ]]; then
    # Print a message and decompress using unxz
    echo "decompressing with xz"
    unxz $ARCHIVE
# Check if the archive ends with .bz2
elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # Print a message and decompress using bunzip2
    echo "decompressing with bzip2"
    bunzip2 $ARCHIVE
# Check if the archive ends with .zip
elif [[ "$ARCHIVE" == *.zip ]]; then
    # Print a message and extract using unzip
    echo "decompressing with zip"
    unzip $ARCHIVE
# Check if the archive ends with .tar
elif [[ "$ARCHIVE" == *.tar ]]; then
    # Print a message and extract using tar
    echo "decompressing with tar"
    tar -xf $ARCHIVE
# Run this if the file extension is not supported
else
    # Print an error message and stop the script
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# Print a message before checking the hash
echo "checking MD5 hash"
# Compare the extracted file against the saved MD5 hash
md5sum -c $HASH
