#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ ! -f build/ESCAPE-X.jar ]; then ./build.sh; fi
exec java -cp "build/ESCAPE-X.jar:lib/*:target/dependency/*" com.escapex.Main
