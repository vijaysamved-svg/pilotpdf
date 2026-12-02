#!/usr/bin/env bash
# Stage the PilotPDF Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.pilotpdf-nightly"
mv "$stage/bin/pilotpdf" "$stage/bin/.pilotpdf-nightly/pilotpdf"
cp "$here/nightly-arch-launch.sh" "$stage/bin/pilotpdf"
chmod 755 "$stage/bin/pilotpdf"
# Keep OCR models under share/pilotpdf-nightly so the Arch nightly package can install
# side-by-side with stable com.deskpilot.pilotpdf without file conflicts on /usr/share/pilotpdf.
if [[ -d "$stage/share/pilotpdf" ]]; then
  mv "$stage/share/pilotpdf" "$stage/share/pilotpdf-nightly"
fi
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
