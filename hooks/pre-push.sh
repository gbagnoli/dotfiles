#!/bin/bash

set -eu

pushd "$(git rev-parse --show-toplevel)" >/dev/null
find . -not -path '*/.git*' -type f -exec sh -c 'file -b --mime-type "$1" | grep -q "text/x-shellscript"' _ {} \; -exec shellcheck -x {} +
popd >/dev/null
