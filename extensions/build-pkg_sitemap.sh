#!/usr/bin/env bash
# Gera extensions/build/pkg_sitemap-<versão>.zip (instalável pelo Gerenciador de Extensões do Joomla 6).
set -euo pipefail
cd "$(dirname "$0")/pkg_sitemap"
VERSION=$(grep -oP '(?<=<version>)[^<]+' pkg_sitemap.xml)
OUT=../build; TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT" "$TMP/packages"
(cd com_sitemap && zip -qr "$TMP/packages/com_sitemap.zip" .)
(cd plg_system_sitemap && zip -qr "$TMP/packages/plg_system_sitemap.zip" .)
cp pkg_sitemap.xml script.php "$TMP/"
rm -f "$OUT/pkg_sitemap-$VERSION.zip"
(cd "$TMP" && zip -qr "$OLDPWD/$OUT/pkg_sitemap-$VERSION.zip" .)
echo "$(cd "$OUT" && pwd)/pkg_sitemap-$VERSION.zip"
