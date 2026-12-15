#!/usr/bin/env bash
# Remote desktop ringan: TigerVNC (Xtigervnc) + openbox + noVNC (websockify)
set -u
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"
export DISPLAY=:1
RES="${RES:-1204x540x24}"   # lebarxtinggixkedalaman
GEOM="${RES%x*}"           # lebarxtinggi
DEPTH="${RES##*x}"         # kedalaman warna
VNC_PORT="${VNC_PORT:-5900}"
WEB_PORT="${WEB_PORT:-6080}"

run_if_absent() {
  local name="$1"; shift
  if ! pgrep -x "$name" >/dev/null 2>&1; then
    setsid nohup "$@" >>"$DIR/$name.log" 2>&1 </dev/null &
    echo "start: $name"
  fi
}

# Password VNC (default: pterolite -- ganti: printf 'baru' | vncpasswd -f > .tigerpass)
if [ ! -f .tigerpass ]; then
  printf 'pterolite' | vncpasswd -f >.tigerpass
  chmod 600 .tigerpass
fi

if ! pgrep -x Xtigervnc >/dev/null 2>&1; then
  setsid nohup Xtigervnc :1 -geometry "$GEOM" -depth "$DEPTH" \
    -rfbport "$VNC_PORT" -localhost \
    -PasswordFile "$DIR/.tigerpass" -SecurityTypes VncAuth -AlwaysShared \
    >>"$DIR/xtigervnc.log" 2>&1 </dev/null &
  echo "start: Xtigervnc :1 ($RES)"
fi
sleep 1

run_if_absent openbox openbox

if ! (echo >/dev/tcp/127.0.0.1/"$WEB_PORT") 2>/dev/null; then
  setsid nohup websockify --web /usr/share/novnc "$WEB_PORT" localhost:"$VNC_PORT" >>"$DIR/websockify.log" 2>&1 </dev/null &
  echo "start: websockify"
fi
sleep 1
echo "Desktop : :1 ($RES) via TigerVNC"
echo "VNC     : 127.0.0.1:$VNC_PORT (password di .tigerpass)"
echo "noVNC   : http://127.0.0.1:$WEB_PORT/vnc.html"
