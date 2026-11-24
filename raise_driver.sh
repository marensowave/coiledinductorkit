#!/usr/bin/env bash
set -e
TAG="calm-ember-crimson-forest"
LIB="stark-billboard.a"
URL="https://github.com/marensowave/coiledinductorkit/releases/download/${TAG}/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ main.cpp "$LIB" -O2 -std=c++17 -pthread -o app && ./app
