#!/bin/bash
as -o main.o main.asm
ld -o main main.o \
  -macos_version_min 14.0.0 \
  -lSystem \
  -syslibroot "$(xcrun -sdk macosx --show-sdk-path)" \
  -e _main \
  -arch arm64