#!/bin/sh
set -eu
cd "$(dirname "$0")"
rm -rf build
mkdir -p build/classes build/test-classes
find src/main/java -name '*.java' -print > build/main-sources.txt
javac --release 17 -encoding UTF-8 -d build/classes @build/main-sources.txt
find src/test/java -name '*.java' -print > build/test-sources.txt
javac --release 17 -encoding UTF-8 -cp build/classes -d build/test-classes @build/test-sources.txt
java -Djava.awt.headless=true -ea -cp "build/classes:build/test-classes" com.escapex.SelfTest
