# Zed TMkUp Language Support

Syntax highlighting and language support for **TMkUp v2.1** — the text markup language of the TNet text network — in the [Zed](https://zed.dev) editor.

## Features

- Syntax highlighting for all TMkUp v2.1 constructs:
  - Headings (`# H1 #` … `###### H6 ######`)
  - Text styles (`*italic*`, `**bold**`, `~~strike~~`, `==highlight==`, etc.)
  - ANSI colors (`{red}…{/red}`, `{bg-blue}…{/bg-blue}`, bright variants)
  - Lists, tasks, definition lists
  - Links and images
  - Code blocks (fenced with language injection)
  - Info blocks (`!!!`), bordered blocks (`%%`), spoilers (`???`)
  - Quotes (`>`)
  - Tables (standard + `@@table` wrapper)
  - Forms (`@@`), radio buttons, select dropdowns
  - Footnotes, comments, variables
  - Metadata blocks (`---tmk-meta`)
- Bracket matching
- Auto-indentation
- Code block language injection (Python, Rust, etc. inside ` ```lang ` fences)

## Installation

### From Zed Extensions (once published)
```bash
zed: extensions
# search for "TMkUp"
```

### Local development
```bash
# Clone this repo into Zed's extensions directory
cd ~/.config/zed/extensions
ln -s /path/to/Zed-TMkUp-Language-Support tmkup

# Or use Zed's dev mode
zed --dev-extension /path/to/Zed-TMkUp-Language-Support
```

## File Association

Files with `.tmkup` and `.tmk` extensions are automatically detected as TMkUp.

## Grammar

The tree-sitter grammar source is in `grammars/tmkup/grammar.js`.

## Просмотр и ошибки (RU)

**TMkUp — это язык разметки (plain-text markup), а не скриптовый язык и не HTML.** Документ `.tmkup` — обычный текст с разметкой, который рендерится TNet-клиентами (например, TBrowser).

### Просмотр (preview) файла .tmkup

Расширения Zed не могут открывать собственные preview-панели: в `zed_extension_api` (0.7.0, wasm32-wasip2) нет хуков webview/preview — только языки, LSP, DAP, slash-команды и т.п. Поэтому для предпросмотра используем связку из репозитория TNet:

```bash
./scripts/preview.sh path/to/file.tmkup
```

Скрипт поднимает локальный `tmutp-server` (из `tnet-tools`), раздающий каталог файла на `127.0.0.1`, и открывает `tmutp://127.0.0.1:<порт>/<файл>` в **TBrowser**, который рендерит TMkUp прямо в терминале. Сервер останавливается при закрытии TBrowser. Пути к бинарникам и порт можно задать переменными окружения `TMUTP_SERVER`, `TBROWSER`, `TMKUP_PREVIEW_PORT`.

### Ошибки синтаксиса

Отдельный LSP для проверки ошибок не нужен: Zed подсвечивает узлы `ERROR` дерева tree-sitter грамматики красной волнистой линией «из коробки». Качество диагностики целиком определяется качеством грамматики (`tree-sitter-tmkup`).

## License

GPL-3.0-or-later
