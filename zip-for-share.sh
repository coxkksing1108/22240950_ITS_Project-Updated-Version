#!/bin/bash
# Packages the website into a zip file that can be shared or uploaded.

cd "$(dirname "$0")"

ZIP_NAME="genai-creative-website.zip"

echo "Packaging website into ${ZIP_NAME}..."

zip -r "${ZIP_NAME}" \
  index.html \
  scenarios/ \
  .github/ \
  server.rb \
  start.command \
  start.sh \
  DEPLOY.md \
  -x "*.DS_Store" \
  -x "*.docx" \
  -x "solutions_raw.txt" \
  -x "*.pl"

echo ""
echo "Created: ${ZIP_NAME}"
echo "You can now email this zip or upload it to a hosting service."
