#!/bin/bash
mkdir -p ~/mydir/subdir1 ~/mydir/subdir2
touch ~/mydir/subdir1/file1.txt ~/mydir/subdir2/file2.txt
find ~/mydir | sed -e "s/[^-][^\/]*\//  │ /g" -e "s/│ \([^ ]\)/├── \1/"
tar -cvf ~/mydir.tar -C ~ mydir
