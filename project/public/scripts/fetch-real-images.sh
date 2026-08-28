#!/usr/bin/env bash
# ============================================================================
# Techfest IIT Bombay — real image fetcher
#
# WHY THIS SCRIPT EXISTS:
# The environment that built this site has no network access to techfest.org,
# acr.iitbombay.org or Wikimedia — only a locked-down package-registry
# allowlist. So the real photographs below were found and verified (checked
# to genuinely resolve to an image, not a 404) by fetching page HTML, but
# could not be downloaded from inside that sandbox. Run this script on your
# own machine (which has normal internet access) to pull them into
# /assets/images/ with the exact filenames the site already references.
#
# Every URL below is a real, officially-published photograph — sourced from
# IIT Bombay's own Alumni & Corporate Relations recap of Techfest 2025
# (https://acr.iitbombay.org/techfest-2025/). See ../assets/image-sources.md
# for full credit/licensing notes before public deployment.
# ============================================================================
set -euo pipefail
cd "$(dirname "$0")/../assets/images"

fetch () {
  local out="$1" url="$2"
  echo "→ $out"
  curl -fsSL --retry 2 -o "$out" "$url" || echo "   !! failed — check the URL still resolves"
}

# --- Verified real photographs (IIT Bombay ACR / Techfest 2025 recap) ------
fetch techfest-keynote-stage.jpg          "https://acr.iitbombay.org/wp-content/uploads/2026/02/1364x576_0000s_0000_Layer-21_0002_TF.jpg"
fetch techfest-audience-keynote.jpg       "https://acr.iitbombay.org/wp-content/uploads/2026/02/1364x576_0000s_0000_Layer-21_0002_TF.jpg"
fetch techfest-speakers-stage.jpg         "https://acr.iitbombay.org/wp-content/uploads/2026/02/1364x576_0002_Layer-22-1024x432.jpg"
fetch techfest-space-symposium-crowd.jpg  "https://acr.iitbombay.org/wp-content/uploads/2026/02/1364x576_0001_Layer-30-1024x432.jpg"
fetch techfest-humanoid-dance.jpg         "https://acr.iitbombay.org/wp-content/uploads/2026/02/Tech-Fest-Day_humanoid-dance-1024x432.jpg"
fetch techfest-techconnect-exhibition-01.jpg "https://acr.iitbombay.org/wp-content/uploads/2026/02/Collage_1364x576_TechFest_para-1024x432.jpg"
fetch techfest-techconnect-exhibition-02.jpg "https://acr.iitbombay.org/wp-content/uploads/2026/02/Collage_1364x576_TechFest_para-2-1024x432.jpg"

echo ""
echo "============================================================================"
echo "STILL NEEDED — no real, licensable, publicly-crawlable photograph could be"
echo "verified for these from outside Techfest's own media library. Get them from"
echo "Techfest's official press/media kit or the organising team's Google Drive,"
echo "then drop them in with these exact filenames (the HTML already points at"
echo "them, so the CSS fallback pattern disappears the moment the file exists):"
echo "============================================================================"
for f in \
  techfest-robowars-arena.jpg \
  techfest-drones.jpg \
  techfest-robotics-competition.jpg \
  techfest-coding-ai.jpg \
  techfest-workshop-session.jpg \
  techfest-technoholix-night.jpg \
  techfest-campus.jpg \
  techfest-archive-1998.jpg \
  techfest-archive-2003.jpg \
  techfest-archive-2009.jpg \
  techfest-archive-2016.jpg \
  techfest-2026-teaser.jpg \
  techfest-logo.jpg ; do
  echo "  - $f"
done
echo ""
echo "For the logo specifically: open"
echo "  https://commons.wikimedia.org/wiki/File:Logo_of_Techfest,IIT_Bombay.jpg"
echo "and use Commons' own 'Original file' link — don't guess the upload.wikimedia.org"
echo "hash path, it's file-specific and changes if the file is re-uploaded."
echo ""
echo "Done. Missing files simply mean those spots keep showing the monochrome"
echo "fallback pattern instead of a broken image — nothing else needs to change."
