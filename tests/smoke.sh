#!/bin/sh
# Black-box HTTP test for the built application: starts the server, checks the
# starter routes, error pages and middleware, then stops it.
#
#   tests/smoke.sh                           the native build
#   OS=linux ARCH=arm64 RUNNER=qemu-aarch64 tests/smoke.sh
#   tests/smoke.sh bin/ingot-linux-x86_64 a specific binary
ulimit -c 0   # a crashing binary (esp. under qemu) must not leave core files in the repo
cd "$(dirname "$0")/.." || exit 1

BIN=${1:-$(make -s bin-path)}
PORT=${PORT:-18$(( $$ % 900 + 100 ))}
BASE="http://127.0.0.1:$PORT"
[ -x "$BIN" ] || { echo "no binary at $BIN (run make first)"; exit 1; }

pass=0 fail=0
ok()  { pass=$((pass + 1)); printf '  \033[32m✓\033[0m %s\n' "$1"; }
bad() { fail=$((fail + 1)); printf '  \033[31m✗\033[0m %s\n      %s\n' "$1" "$2"; }

LOG=$(mktemp)
APP_PORT=$PORT $RUNNER "$BIN" serve >"$LOG" 2>&1 &
PID=$!
cleanup() { kill "$PID" 2>/dev/null; wait "$PID" 2>/dev/null; rm -f storage/framework/down "$LOG"; }
trap cleanup EXIT INT TERM

i=0
until curl -s -o /dev/null "$BASE/"; do
    i=$((i + 1)); [ $i -gt 50 ] && { echo "server did not start:"; cat "$LOG"; exit 1; }
    sleep 0.1
done

# expect <description> <status> <grep-pattern|-> <curl args...>
expect() {
    desc=$1 want=$2 pat=$3; shift 3
    out=$(curl -s -i --max-time 5 "$@")
    got=$(printf '%s' "$out" | head -1 | cut -d' ' -f2)
    if [ "$got" != "$want" ]; then bad "$desc" "status $got, wanted $want"; return; fi
    if [ "$pat" != "-" ] && ! printf '%s' "$out" | grep -q -- "$pat"; then
        bad "$desc" "response lacks: $pat"; return
    fi
    ok "$desc"
}
# expect_not <description> <status> <grep-pattern> <curl args...> — pattern absent
expect_not() {
    desc=$1 want=$2 pat=$3; shift 3
    out=$(curl -s -i --max-time 5 "$@")
    got=$(printf '%s' "$out" | head -1 | cut -d' ' -f2)
    if [ "$got" != "$want" ]; then bad "$desc" "status $got, wanted $want"; return; fi
    if printf '%s' "$out" | grep -q -- "$pat"; then bad "$desc" "response has: $pat"; return; fi
    ok "$desc"
}

echo "Smoke-testing $BIN on :$PORT"
expect "GET /"                         200 "It works."                   "$BASE/"
expect "layout shows the app name"     200 "<title>Welcome"              "$BASE/"
expect "GET /hello/{name}"             200 "Hello, World!"               "$BASE/hello/World"
expect "route parameter is escaped"    200 "Hello, &lt;b&gt;"            "$BASE/hello/%3Cb%3E"
expect "HEAD /"                        200 "-"                           -I "$BASE/"
expect "unknown route -> 404 page"     404 "Not Found"                   "$BASE/nope"
expect "wrong method -> 405"           405 "-"                           -X POST "$BASE/"
expect "trailing slash -> 301"         301 "Location: /hello/x"          "$BASE/hello/x/"
expect "static file"                   200 "Content-Type: text/css"      "$BASE/css/app.css"
resp=$(printf 'garbage\r\n\r\n' | curl -s --max-time 5 telnet://127.0.0.1:$PORT 2>/dev/null | head -1)
case $resp in *" 400 "*) ok "malformed request -> 400" ;; *) bad "malformed request -> 400" "got: $resp" ;; esac

mkdir -p storage/framework && touch storage/framework/down
expect "maintenance mode -> 503"       503 "Service Unavailable"         "$BASE/"
rm -f storage/framework/down

if grep -q 'GET /hello/World' "$LOG"; then ok "request log written"; else bad "request log written" "$(tail -3 "$LOG")"; fi

echo
echo "  $pass passed, $fail failed"
[ "$fail" -eq 0 ]
