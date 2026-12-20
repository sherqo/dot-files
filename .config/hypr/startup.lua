-- startup.lua

hl.on("hyprland.start", function()
    -- give D-Bus/systemd-activated apps (Thunar, portals, gio launch) the same cursor as everything else
    hl.exec_cmd("dbus-update-activation-environment --systemd XCURSOR_THEME XCURSOR_SIZE HYPRCURSOR_THEME HYPRCURSOR_SIZE QT_CURSOR_THEME QT_CURSOR_SIZE")
    hl.exec_cmd("swaybg -i ~/media/img/wallpapers/train-blossom.png -m fill")
    hl.exec_cmd("waybar")
    hl.exec_cmd("wl-paste --watch clipvault store")
    hl.exec_cmd("GSK_RENDERER=ngl __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json swayosd-server") -- OSD on Intel iGPU (keeps it off the NVIDIA card)
    hl.exec_cmd("GSK_RENDERER=cairo swaync") -- notification center (cairo = software rendering, ~300MB -> ~90MB)
    hl.exec_cmd("hypridle")

    hl.exec_cmd("mkdir -p ~/gdrive && rclone mount gdrive: ~/gdrive --vfs-cache-mode full --vfs-cache-max-size 15G --vfs-cache-max-age 2160h --dir-cache-time 72h --attr-timeout 24h --poll-interval 30s --vfs-read-chunk-size 128M --buffer-size 64M --vfs-fast-fingerprint --daemon")

    -- fix screen sharing after xdg-desktop-portal 1.22 
    hl.exec_cmd("/usr/lib/xdg-desktop-portal &")

    -- Autostart apps
    hl.exec_cmd("sleep 5 && discord --start-minimized") -- ensure everything is good so the tray works
end)
