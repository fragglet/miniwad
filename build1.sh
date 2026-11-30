#!/bin/bash
set -e
cd "$(dirname "$0")"
rm -rf build1 miniwad1.wad
mkdir -p build1/textures
for d in bootstrap flats graphics levels lumps musics patches sounds sprites; do
	ln -s ../$d build1/$d
done
cp textures1/texture1.txt textures1/texture2.txt build1/textures/
cp wadinfo1.txt build1/wadinfo.txt
(cd build1 && deutex -iwad \
       -doom2 bootstrap/ \
       -flats -patches -textures \
       -graphics -levels -lumps \
       -musics -sounds -textures \
       -sprites \
       -build wadinfo.txt ../miniwad1.wad)
rm -rf build1
