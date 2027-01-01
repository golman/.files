# Правила работы с репозиторием

Персональные конфигурации macOS, деплоимые через Dotbot. `CLAUDE.md` только отсылает сюда — `AGENTS.md` единственный источник инструкций для агентов.

## Устройство

- `install.conf.yaml` — источник правды для симлинков и bootstrap-команд; файл в `config/` без записи в `link:` на машину не попадёт.
- `dotbot/` — upstream-подмодуль (`ignore = dirty`), не редактировать.
- `install.sh` перед вызовом Dotbot всегда выполняет `git submodule sync` и `git submodule update --init --recursive dotbot`, даже с `--only link`.
- `defaults:` задаёт `link: {create: true, relink: true}`: существующие симлинки пересоздаются без подтверждения, `force` не требуется.
- Директории `~/.config/bat`, `~/.config/fastfetch` и `~/.config/yazi` линкуются целиком на `config/bat`, `config/fastfetch` и `config/yazi`: новый файл внутри них не требует новой записи `link:`.
- `brewfile`, `icons/`, `nightTab.json` и `wallpaper.jpg` не деплоятся `install.conf.yaml` (обои не линкуются, а используются по пути из репозитория). Полная `./install.sh` из секции `shell:` (не `--only link`) также задаёт обои (`wallpaper.jpg` через `osascript`) и часть macOS-настроек (`defaults` для Dock/Launchpad, `.DS_Store`, клавиатуры); остальные ручные шаги — в `README.md`.

## Команды

- `./install.sh --only link` — обновление только симлинков (без `clean` и `shell`).
- `./install.sh --dry-run` — предпросмотр; полный `./install.sh` — bootstrap (Homebrew, `brew bundle`, `chsh -s $(which fish)`, `bat cache --build`), а не перелинковка.
- После смены тем bat: `bat cache --build`. После правки `config/karabiner.edn`: `goku`.
- Сборки, линтера и тестов для пользовательских конфигов нет; проверка — целевая программа и запись в `install.conf.yaml`.

## Неочевидные связи конфигов

- Тема TokyoNight задаётся в нескольких местах: палитра `tokyonight` в `config/starship.toml`, `SKIM_DEFAULT_OPTIONS` в `config/fish/config.fish`, `config/fish/themes/TokyoNight.theme` (выбирается через `fish_config theme choose TokyoNight`), `theme = "tokyonight"` в Helix, `config/bat/themes/Tokyonight Night.tmTheme`, `gui.theme` в lazygit, `config/yazi/flavors/tokyonight-*` и `syntax-theme = Tokyonight Night` для delta в `.gitconfig`. Светлая TokyoNight Day включается автоматически только в fish (`[light]`/`[dark]` в теме), bat (`--theme="auto:system"`, `--theme-dark`/`--theme-light` и `Tokyonight Day.tmTheme`), lazygit (`gui.lightTheme` и `git.diffRenderers` с delta `--{{colorScheme}}`) и yazi (`config/yazi/theme.toml`); starship, skim, Helix и delta в обычном `git diff` используют только Night.
- Delta подключается в двух местах: в `.gitconfig` как `core.pager` (обычный `git diff`) и в `config/lazygit/config.yml` через `git.diffRenderers` (lazygit не читает `core.pager`); `config/fish/config.fish` загружает `carapace` для автодополнений fish.
- Даты и время везде абсолютные в формате `yyyy.mm.dd hh:mm:ss` (с ведущими нулями), без относительного времени: `log.date`/`blame.date` в `.gitconfig`, `gui.timeFormat`/`gui.shortTimeFormat` в lazygit (Go layout `2006.01.02 15:04:05`), `Linemode:mtime`/`btime` в `config/yazi/init.lua` и `linemode = "mtime"` в `config/yazi/yazi.toml`, секция `Time / Date` в `config/fastfetch/config.jsonc`, `eza --time-style` в `config/fish/config.fish`. В секции `Time / Date` fastfetch после даты и времени в скобках показывается прошедшее время через `config/fastfetch/age`. При добавлении новых вывода дат придерживаться того же формата.
- `config/helix/languages.toml` задаёт внешние форматтеры только для ручного форматирования (`auto-format = false`, встроенные `space f` или `:format`); `markdown` намеренно использует только `markdown-oxide` (по умолчанию Helix запускает ещё и `marksman`), `bash` — `bash-language-server`/`shfmt`, `toml` — `taplo`.
- `config/fish/config.fish` до проверки `status is-interactive` выполняется для всех fish, включая `fish -c`; для цвета grep использует `GREP_COLOR`, а не `GREP_COLORS` (BSD grep в macOS).
- Уведомления OpenCode в Rex: при `TERM_PROGRAM = rex` `config/fish/config.fish` выставляет `OPENTUI_NOTIFICATION_PROTOCOL=osc777`, потому что OpenTUI не распознаёт Rex в автоопределении протокола нотификаций; сами `attention.notifications`/`attention.sound` задаются в `config/opencode/cli.json` (линкуется в `~/.config/opencode/cli.json`).
- Steam не ставится из `brewfile` (`cask "steam"` удалён: официальный установщик — Intel-only и требует Rosetta): `scripts/steam-arm64-mac.sh` (vendored MIT из `i1rr/steam-arm64-mac`) ставит universal bootstrapper Valve и пропускает уже arm64-приложение без `--force`; полный `./install.sh` вызывает его после `brew bundle`.

## Безопасность, стиль, коммиты

- `clean:` удаляет только битые симлинки: `~/` с `force: true` (включая ссылки вне репозитория) и `~/.config` с `recursive: true` (без `force`); рекурсии по `~/` нет.
- Не добавлять секреты, токены и личные пути. Изменения с ручными шагами или условиями описывать в `README.md`.
- YAML: отступ 2 пробела. `brewfile`: группы taps/formulae/casks/npm, алфавит внутри группы, `trusted: true` для taps. В темах сохранять палитру TokyoNight.
- Коммиты: короткое описание в нижнем регистре, глагол в повелительном, одна тема (`add lazygit configuration`). В PR: программа, поведение конфигурации, ручные действия, способ проверки.
