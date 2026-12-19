#!/usr/bin/env bash
greet() {
  echo "Bonjour depuis feature A et B!"
}

if [[ $BASH_SOURCE == "$0" ]]; then
  greet "$@"
fi
