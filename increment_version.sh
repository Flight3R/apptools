#!/bin/bash
VERSION_FILE="version"

# Read current version
if [[ ! -f $VERSION_FILE ]]; then
    echo "0.0.0" > $VERSION_FILE
fi

version=$(cat $VERSION_FILE)

IFS='.' read -r major minor patch <<< "$version"

# Increment patch and handle carryover
patch=$((patch + 1))
if [[ $patch -ge 10 ]]; then
    patch=0
    minor=$((minor + 1))
    if [[ $minor -ge 10 ]]; then
        minor=0
        major=$((major + 1))
    fi
fi

new_version="$major.$minor.$patch"
echo "$new_version" > $VERSION_FILE
echo -n $new_version

