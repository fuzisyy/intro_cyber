#!/bin/bash

# Save the first input as the file name
FILE=$1
# Set the name for the tar archive
ARCHIVE=$FILE.tar
# Set the name for the zip archive
ZIP=$FILE.zip
# Set the name for the md5 hash file
HASH=$FILE.md5
# Save the second input as the compression type
COMPRESSION=$2

# Check if the file exists
if [[ ! -f $FILE ]]; then
    # Print an error if the file is not found
    echo "ERROR: file does not exist: $FILE"
    # Stop the script
    exit 1
fi

# Print a message before hashing
echo "computing MD5 hash"
# Create the MD5 hash of the file and save it to the hash file
md5sum $FILE > $HASH

# Check if the compression type is GZIP
if [[ "$COMPRESSION" == GZIP ]]; then
    # Print a message and compress using gzip
    echo "compressing with gzip"
    gzip $FILE
# Check if the compression type is XZ
elif [[ "$COMPRESSION" == XZ ]]; then
    # Print a message and compress using xz
    echo "compressing with xz"
    xz $FILE
# Check if the compression type is BZIP2
elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # Print a message and compress using bzip2
    echo "compressing with bzip2"
    bzip2 $FILE
# Check if the compression type is ZIP
elif [[ "$COMPRESSION" == ZIP ]]; then
    # Print a message and compress using zip
    echo "compressing with zip"
    zip $ZIP $FILE
# Check if the compression type is TAR
elif [[ "$COMPRESSION" == TAR ]]; then
    # Print a message and bundle using tar
    echo "compressing with tar"
    tar -cf $ARCHIVE $FILE
# Run this if none of the compression types match
else
    # Print an error message and stop the script
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi
