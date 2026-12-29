#!/bin/sh
set -e
rm -rf _site && mkdir _site
cp -r debs index.html CydiaIcon.png _site/
cd _site
dpkg-scanpackages -m debs /dev/null > Packages
gzip -9kf Packages
bzip2 -9kf Packages
apt-ftparchive -c ../repo.conf release . > ../Release.tmp
mv ../Release.tmp Release
