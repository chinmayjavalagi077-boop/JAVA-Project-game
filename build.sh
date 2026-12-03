#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p build/classes
find src/main/java -name '*.java' -print > build/main-sources.txt
javac --release 17 -encoding UTF-8 -d build/classes @build/main-sources.txt
if [ -d src/main/resources ]; then cp -R src/main/resources/. build/classes/; fi
jar --create --file build/ESCAPE-X.jar --main-class com.escapex.Main -C build/classes .
printf 'Built build/ESCAPE-X.jar\n'
