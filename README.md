# change-server-ip

Небольшая утилита при блокировке ip для серверов с **3x-ui** + **telemt** + **MTProxyL**.

https://github.com/MHSanaei/3x-ui

https://github.com/telemt/telemt

https://github.com/Liafanx/MTProxyL

Заменяет старый публичный IP-адрес сервера на новый в известных конфигурационных файлах, создаёт резервную копию и перезапускает затронутые сервисы.

## Что изменяет

- `/etc/x-ui/install-result.env` (`XUI_ACCESS_URL`)
- `/opt/mtproxyl/settings.conf` (`CUSTOM_IP`)
- `/opt/mtproxyl/mtproxy/config.toml` (`public_host`)
- `/opt/mtproxyl/.web-public-ip`
- `/etc/telemt/telemt.toml` (`[general.links].public_host`)

Перед любыми изменениями создаётся резервная копия:

```text
/root/ip-change-backup-YYYYMMDD-HHMMSS/
```

## Требования

- Linux
- Python 3.8+
- права root
- systemd (для перезапуска сервисов)

## Установка

```bash
git clone https://github.com/MarcoGera/change-server-ip.git
cd change-server-ip
sudo ./install.sh
```

Или ручная установка:

```bash
sudo install -m 0755 ./change-server-ip /usr/local/bin/change-server-ip
```

## Использование

Автоопределение старого IP и замена на новый:

```bash
sudo change-server-ip 1.2.3.4
```

Явно указать старый и новый IP:

```bash
sudo change-server-ip 1.2.3.4 5.6.7.8
```

Пробный запуск (показать изменения, не менять файлы):

```bash
sudo change-server-ip 1.2.3.4 --dry-run --scan
```

## Параметры

```text
позиционные аргументы:
  new_ip              Новый IP-адрес сервера (будет запрошен, если не указан)
  old_ip              Старый IP-адрес (определяется автоматически, если не указан)

опции:
  -h, --help          Показать справку
  --old OLD_OPT       Старый IP-адрес (альтернатива позиционному аргументу)
  --dry-run           Показать, что будет изменено, без внесения изменений
  --no-restart        Не перезапускать сервисы
  --restart-xui       Также перезапустить x-ui, если он активен
  --restart-mtproxyl  Также перезапустить mtproxyl, если он активен
  --scan              Проверить типичные каталоги конфигов на остатки старого IP
```

## Примечания

- По умолчанию утилита перезапускает `telemt`, если сервис активен, чтобы применился новый `public_host`.
- `x-ui` обычно не требует перезапуска из-за `install-result.env`; используйте `--restart-xui` только при необходимости.
- Исторические файлы логов не изменяются.
- Настройки inbound/host в базе данных 3x-ui не изменяются; обычно они не содержат публичный IP сервера. Если вы настроили IP-based hosts/links в панели, обновите их в интерфейсе 3x-ui.
