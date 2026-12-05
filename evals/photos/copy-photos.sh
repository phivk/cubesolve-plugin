#!/bin/bash
# puts the case's photos in the run's working directory, where an attached photo would be
set -euo pipefail
cp -R "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/photos" ./photos
