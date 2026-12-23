# waydroid-share

Small systemd helper that bind-mounts a host folder into **Waydroid** as shared storage.

- Host folder: `~/android`
- Inside Waydroid: `/sdcard/AndroidShare`

The service watches for a running Waydroid session and re-applies the bind mount after each boot.

## Install

```bash
git clone https://github.com/yggdrasil124/waydroid-share.git
cd waydroid-share
sudo bash install.sh
```

## Files

- `waydroid-share-android` — mount loop script
- `waydroid-share-android.service` — systemd unit
- `install.sh` — installs script/unit and enables the service

## Notes

- Paths/user are hardcoded for `yggdrasil124`; edit before use on another machine.
- Requires Waydroid/LXC installed and the Waydroid data path present.

## License

MIT — see [LICENSE](LICENSE).
