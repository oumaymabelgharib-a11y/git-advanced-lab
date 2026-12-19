#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
source ./greetA.sh
expected='Bonjour depuis feature A et B!'
[[ $(greet) == "$expected" ]]
[[ $(./greetA.sh) == "$expected" ]]
greet
