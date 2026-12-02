#!/usr/bin/env bash
# preview.sh — предпросмотр .tmkup-файла в TBrowser через локальный tmutp-server.
#
# Zed-расширения не могут открывать собственные preview-панели (в zed_extension_api
# нет webview/preview-хуков), поэтому используем связку из репозитория TNet:
#   1. поднимаем tmutp-server (tnet-tools), раздающий каталог файла на localhost;
#   2. открываем tmutp://127.0.0.1:<port>/<имя файла> в TBrowser,
#      который рендерит TMkUp прямо в терминале.
#
# Использование:
#   ./scripts/preview.sh path/to/file.tmkup
#
# Переменные окружения:
#   TMUTP_SERVER       путь к бинарнику tmutp-server
#                      (по умолчанию tnet-tools/target/release/tmutp-server рядом
#                       с этим репозиторием, иначе `tmutp-server` из PATH)
#   TBROWSER           путь к бинарнику tbrowser (по умолчанию `tbrowser` из PATH)
#   TMKUP_PREVIEW_PORT порт localhost (по умолчанию 18100)

set -euo pipefail

FILE="${1:-}"
if [[ -z "$FILE" ]]; then
	echo "Usage: $0 <file.tmkup>" >&2
	exit 1
fi

FILE="$(realpath "$FILE")"
if [[ ! -f "$FILE" ]]; then
	echo "error: no such file: $FILE" >&2
	exit 1
fi

DIR="$(dirname "$FILE")"
BASE="$(basename "$FILE")"

# --- tmutp-server -------------------------------------------------------------
EXT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TNET_DIR="$(dirname "$EXT_DIR")"
DEFAULT_SERVER="$TNET_DIR/tnet-tools/target/release/tmutp-server"
if [[ -n "${TMUTP_SERVER:-}" ]]; then
	SERVER="$TMUTP_SERVER"
elif [[ -x "$DEFAULT_SERVER" ]]; then
	SERVER="$DEFAULT_SERVER"
else
	SERVER="$(command -v tmutp-server || true)"
fi
if [[ -z "${SERVER:-}" || ! -x "$SERVER" ]]; then
	echo "error: tmutp-server not found. Build tnet-tools (cargo build --release -p tmutp-server) or set TMUTP_SERVER." >&2
	exit 1
fi

TBROWSER_BIN="${TBROWSER:-tbrowser}"
if ! command -v "$TBROWSER_BIN" >/dev/null 2>&1; then
	echo "error: tbrowser not found in PATH. Install TBrowser or set TBROWSER." >&2
	exit 1
fi

# --- временный конфиг сервера -------------------------------------------------
WORK="$(mktemp -d /tmp/tmkup-preview.XXXXXX)"
chmod 700 "$WORK"
# compression_cache обязан лежать вне root, иначе сервер не запустится.
mkdir -p "$WORK/cache"
chmod 700 "$WORK/cache"

PORT="${TMKUP_PREVIEW_PORT:-18100}"
cat > "$WORK/tmutp-config.toml" <<EOF
port = $PORT
root = "$DIR"
bind_address = "127.0.0.1"
compression_cache = "$WORK/cache"
compression_cache_enable = false
EOF

cleanup() {
	[[ -n "${SERVER_PID:-}" ]] && kill "$SERVER_PID" 2>/dev/null || true
	rm -rf "$WORK"
}
trap cleanup EXIT INT TERM

"$SERVER" -c "$WORK/tmutp-config.toml" > "$WORK/server.log" 2>&1 &
SERVER_PID=$!

# ждём, пока сервер поднимет порт
for _ in $(seq 1 50); do
	if (exec 3<>"/dev/tcp/127.0.0.1/$PORT") 2>/dev/null; then
		exec 3>&- 3<&-
		break
	fi
	if ! kill -0 "$SERVER_PID" 2>/dev/null; then
		echo "error: tmutp-server exited early:" >&2
		cat "$WORK/server.log" >&2
		exit 1
	fi
	sleep 0.1
done

URL="tmutp://127.0.0.1:$PORT/$BASE"
echo "Previewing $FILE"
echo "  server: tmutp://127.0.0.1:$PORT/ (root: $DIR)"
echo "  opening in TBrowser: $URL"

"$TBROWSER_BIN" "$URL"
