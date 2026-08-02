#!/bin/bash
#
# Extrae los blobs propietarios de ESTA caja.
#
# Por que no se copian del vendor publicado: se comparo por md5 y varios
# binarios con el MISMO nombre DIFIEREN entre placas.
#   libVE.so       identico     libOmxVdec.so  DISTINTO
#   libawh264.so   identico     libawh265.so   DISTINTO
# Copiarlos del repo publicado meteria decodificadores de otra placa.
#
# Uso:
#   ./extract-files.sh <ruta-al-vendor.img>     desde una imagen
#   ./extract-files.sh adb                      desde la caja por ADB
#
set -e
DEVICE=eros-p1
VENDOR=mbox
DEVICE_PATH="$(cd "$(dirname "$0")" && pwd)"
OUT="$DEVICE_PATH/../../../vendor/$VENDOR/$DEVICE/proprietary"
LIST="$DEVICE_PATH/proprietary-files.txt"

[ -f "$LIST" ] || { echo "falta $LIST"; exit 1; }
mkdir -p "$OUT"

extraer_de_img() {
  local img="$1"
  command -v 7z >/dev/null || { echo "hace falta p7zip"; exit 1; }
  local n=0 fallos=0
  while read -r f; do
    case "$f" in ''|'#'*) continue;; esac
    local rel="${f#vendor/}"
    mkdir -p "$OUT/$(dirname "$rel")"
    if 7z e -so "$img" "$rel" > "$OUT/$rel" 2>/dev/null && [ -s "$OUT/$rel" ]; then
      n=$((n+1))
    else
      rm -f "$OUT/$rel"; echo "  FALTA $rel"; fallos=$((fallos+1))
    fi
  done < "$LIST"
  echo "extraidos: $n   ausentes: $fallos"
}

extraer_de_adb() {
  adb wait-for-device
  local n=0 fallos=0
  while read -r f; do
    case "$f" in ''|'#'*) continue;; esac
    local rel="${f#vendor/}"
    mkdir -p "$OUT/$(dirname "$rel")"
    if adb pull "/vendor/$rel" "$OUT/$rel" >/dev/null 2>&1; then
      n=$((n+1))
    else
      echo "  FALTA $rel"; fallos=$((fallos+1))
    fi
  done < "$LIST"
  echo "extraidos: $n   ausentes: $fallos"
}

case "${1:-}" in
  adb) extraer_de_adb;;
  "")  echo "uso: $0 <vendor.img> | adb"; exit 1;;
  *)   [ -f "$1" ] || { echo "no existe $1"; exit 1; }; extraer_de_img "$1";;
esac

echo "blobs en: $OUT"
echo "ahora: ./setup-makefiles.sh"
