#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-all}"

case "$TARGET" in
  android)
    robot -d results/android tests/android_calculator.robot
    ;;
  ios)
    robot -d results/ios tests/ios_calculator.robot
    ;;
  all)
    robot -d results/android tests/android_calculator.robot
    robot -d results/ios tests/ios_calculator.robot
    ;;
  *)
    echo "Usage: ./scripts/run_tests.sh [android|ios|all]"
    exit 1
    ;;
esac
