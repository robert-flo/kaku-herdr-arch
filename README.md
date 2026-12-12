# kaku-herdr-arch

Paquete Arch (`any`) de [`kaku-app/kaku-herdr`](https://github.com/kaku-app/kaku-herdr) (marca **革 | kaku**), publicado en el canal `stable` de `[omarchy-personal]`.

## Qué instala

- `/usr/bin/kaku-herdr-apply` — aplicador SSoT de Herdr App (mods, keys blindados por symlink, shims Linux, Plannotator).
- `/usr/bin/hc` — shim de Herdr Chats en `PATH` del sistema (cero ediciones a `.bashrc`/`.zshrc`/`config.fish`).
- `/usr/share/kaku-herdr/` — mods pinneados desde los forks en `kaku-app` (`herdr-inbox`, `herdr-mentions`, `herdr-chats`, `herdr-pilot`), `mods.lock.json`, `config/` y `shims/`.
- `/usr/lib/systemd/user/kaku-herdr-sync.{path,service}` (habilitado en `default.target.wants`) — sincroniza automáticamente Herdr App tras cada actualización vía `pacman -Syu`.
- `/usr/share/licenses/kaku-herdr/LICENSE` (MIT).

## Compilar y validar en local

```bash
make build
make test
```
