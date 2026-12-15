# Remote Desktop Sandbox

Desktop virtual ringan tanpa GPU: **TigerVNC (Xtigervnc)** + openbox + noVNC.

## Start / stop

```bash
/root/desktop/start.sh    # Xtigervnc :1, openbox, websockify
/root/desktop/stop.sh
```

- Resolusi default `1204x540x24` (setengah dari Samsung Galaxy A13 landscape 2408x1080).
  Ubah: `RES=1280x720x24 /root/desktop/start.sh`
- VNC langsung : `127.0.0.1:5900` (password VNC default: `pterolite`, file `.tigerpass`)
- noVNC web   : `http://127.0.0.1:6080/vnc.html`
- noVNC publik: lihat `novnc-tunnel.log` (tunnel ssh ke localhost.run)

## Firefox

```bash
DISPLAY=:1 MOZ_DISABLE_CONTENT_SANDBOX=1 LIBGL_ALWAYS_SOFTWARE=1 \
  /opt/firefox/firefox --no-remote --profile /root/desktop/firefox-profile
```

Firefox 162 di `/opt/firefox` (bukan snap). Profil memakai software rendering.

## Tips agar lebih mulus

- Turunkan resolusi (`RES=1024x576x24`)
- Di noVNC: Settings -> Scaling "Remote", Quality ~6, Compression ~2
- Jangan buka banyak tab / animasi
- Video YouTube di browser akan tetap berat (tanpa GPU); alternatif: `mpv` + `yt-dlp`

## Batasan jujur

- Tanpa GPU: enkode layar di CPU (1,25 core) -> UI browsing cukup, video patah-patah
- noVNC tidak mendukung audio
- Ini desktop bersama di sandbox, bukan isolasi container penuh
