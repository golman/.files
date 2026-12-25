# Правила работы с репозиторием

Персональные конфигурации macOS, деплоимые через Dotbot. `CLAUDE.md` только отсылает сюда — `AGENTS.md` единственный источник инструкций для агентов.

## Устройство

- `install.conf.yaml` — источник правды для симлинков и bootstrap-команд; файл в `config/` без записи в `link:` на машину не попадёт.
- `dotbot/` — upstream-подмодуль (`ignore = dirty`), не редактировать.
- `install.sh` перед вызовом Dotbot всегда выполняет `git submodule sync` и `git submodule update --init --recursive dotbot`, даже с `--only link`.
- `defaults:` задаёт `link: {create: true, relink: true}`: существующие симлинки пересоздаются без подтверждения, `force` не требуется.
- Директории линкуются целиком: `~/.config/bat → config/bat`, `~/.warp/themes → warp/themes`; новый файл внутри них не требует новой записи `link:`.
- `brewfile`, `warp/themes/`, `icons/`, `wallpapers/`, `honk.aiff`, `nightTab.json` не деплоятся `install.conf.yaml`. Ручные шаги и macOS-настройки — в `README.md` (автоматизацией не покрыты).

## Команды

- `./install.sh --only link` — обновление только симлинков (без `clean` и `shell`).
- `./install.sh --dry-run` — предпросмотр; полный `./install.sh` — bootstrap (Homebrew, `brew bundle`, `chsh -s $(which fish)`, `bat cache --build`, npm), а не перелинковка.
- После смены тем bat: `bat cache --build`. После правки `config/karabiner.edn`: `goku`.
- Сборки, линтера и тестов для пользовательских конфигов нет; проверка — целевая программа и запись в `install.conf.yaml`.

## Неочевидные связи конфигов

- `config/fish/config.fish` вызывает `fish_config theme choose TokyoNight` → `config/fish/themes/TokyoNight.theme` с секциями `[light]`/`[dark]`. В светлой теме fish подменяет точную строку `palette = "tokyonight_moon"` из `~/.config/starship.toml` на `tokyonight_day` в `~/.cache/starship-tokyonight-day.toml` и задаёт `SKIM_DEFAULT_OPTIONS` для `sk`; эта строка в `starship.toml` — якорь подмены, а не просто оформление.
- `config/ghostty/config.ghostty` hot-reload'ится при сохранении, кроме `background-opacity` и `quick-terminal-position` (нужен перезапуск Ghostty); уведомления о завершении команд делает сам Ghostty, fish-плагин не нужен.
- `config/fish/config.fish` до проверки `status is-interactive` выполняется для всех fish, включая `fish -c`; для цвета grep использует `GREP_COLOR`, а не `GREP_COLORS` (BSD grep в macOS).

## Безопасность, стиль, коммиты

- `clean:` удаляет только битые симлинки: `~/` с `force: true` (включая ссылки вне репозитория) и `~/.config` с `recursive: true` (без `force`); рекурсии по `~/` нет.
- Не добавлять секреты, токены и личные пути. Изменения с ручными шагами или условиями описывать в `README.md`.
- YAML: отступ 2 пробела. `brewfile`: группы taps/formulae/casks/..., алфавит внутри группы, `trusted: true` для taps. В темах сохранять палитру TokyoNight.
- Коммиты: короткое описание в нижнем регистре, глагол в повелительном, одна тема (`add lazygit configuration`). В PR: программа, поведение конфигурации, ручные действия, способ проверки.
