## 1.0.33

- Update LaraPaper to 0.52.1 (https://github.com/usetrmnl/larapaper/releases/tag/0.52.1)

## 1.0.32

- Update LaraPaper to 0.52.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.52.0)

## 1.0.31

- Update LaraPaper to 0.51.1 (https://github.com/usetrmnl/larapaper/releases/tag/0.51.1)

## 1.0.30

- Give compiled views and caches back to www-data after the startup "artisan optimize" step, which runs as root.

## 1.0.29

- Run the queue worker and scheduler as www-data instead of root. Fixes plugins failing to render with "touch(): Utime failed: Operation not permitted" after updates.

## 1.0.28

- Update LaraPaper to 0.51.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.51.0)

## 1.0.27

- Update LaraPaper to 0.50.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.50.0)

## 1.0.26

- Update LaraPaper to 0.49.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.49.0)

## 1.0.25

- Update LaraPaper to 0.48.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.48.0)

## 1.0.24

- Update LaraPaper to 0.47.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.47.0)

## 1.0.23

- Update LaraPaper to 0.46.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.46.0)

## 1.0.22

- Update LaraPaper to 0.45.1 (https://github.com/usetrmnl/larapaper/releases/tag/0.45.1)

## 1.0.21

- Update LaraPaper to 0.45.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.45.0)

## 1.0.20

- Update LaraPaper to 0.44.0 (https://github.com/usetrmnl/larapaper/releases/tag/0.44.0)

## 1.0.19

- Keep rendered screens and uploaded images in the add-on config folder (`/config/storage`), so they survive restarts and updates and are included in backups. Before, they were lost on every restart, and the device and the web preview pointed at a missing image until the next render

## 1.0.18

- Bring back the "Open Web UI" button. It opens LaraPaper on port 8080 of the address you use for Home Assistant
- Fix friendly option names not showing: the translations file is now in the add-on folder
- Plainer option names and descriptions

## 1.0.17

- Friendly option names and descriptions in the Configuration tab
- Advanced options (PHP workers, memory, cloud proxy) are now optional with sensible defaults; set them under "Show unused optional configuration options"
- Pin LaraPaper to a specific upstream release (0.43.1); a scheduled GitHub workflow bumps it when upstream publishes a new release
- Remove the "Open Web UI" button (it pointed at the Home Assistant host name over HTTPS, which LaraPaper does not serve)

## 1.0.16

- Disable Home Assistant ingress: LaraPaper builds absolute asset URLs and does not support running under the ingress sub-path, so the page loaded without CSS/JS. Open the web UI on port 8080 instead ("Open Web UI" button) and set `app_url` to that address
- One-time APP_KEY import: place an existing key in the add-on config folder as `app_key`; it is moved to `/data/app_key` on start and the file is removed

## 1.0.0

- Initial release
- Supports aarch64 and amd64
- Persistent SQLite database and APP_KEY in `/data`
- Configurable PHP-FPM pool, memory limit, timezone, log level, and TRMNL proxy settings
