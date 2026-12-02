# Zed TMkUp Language Support

Syntax highlighting for **TMkUp v2.1** — the text markup language of the TNet text network — in the [Zed](https://zed.dev) editor.

This extension is grammar-only: **no LSP, no language server**. Syntax errors are shown by Zed automatically, as red squiggles on tree-sitter `ERROR` nodes (see [Error checking](#error-checking)).

## Features

- Syntax highlighting for TMkUp v2.1 constructs:
  - Metadata blocks (`---tmk-meta` … `---tmk-meta`), keys and values
  - Headings (`# H1 #` … `###### H6 ######`)
  - Text styles (`*italic*`, `**bold**`, `***bold italic***`, `~~strike~~`, `==highlight==`, `^sup^`, `~sub~`)
  - ANSI colors (`{red}…{/red}`, `{bg-blue}…{/bg-blue}`, bright variants `{bred}`, `{bg-bred}`, reset `{/}`)
  - Variables (`{{ name }}`)
  - Lists (unordered, ordered, definition) and tasks (`[ ]`, `[x]`, `[~]`)
  - Links `[text](url)` and images `![alt](url {height=90})`
  - Inline code and fenced code blocks (``` ```lang ```)
  - Blocks: info (`!!!`), color (`%%`), spoiler (`???`), forms (`@@`) with attributes
  - Quotes (`>`), tables (`| a | b |`), footnotes (`[^1]`), comments (`//`, `/* */`)
- Bracket matching and auto-indentation

## Installation

### From Zed Extensions

```text
zed: extensions → search for "TMkUp"
```

### Local development

```bash
git clone https://github.com/TextNet-Foundation/Zed-TMkUp-Language-Support.git
# install as a dev extension
zed: install dev extension → pick the cloned directory
# or drop/symlink it into Zed's extension work directory:
#   ~/.local/share/zed/extensions/work/tmkup
```

Files with `.tmkup` and `.tmk` extensions are detected as TMkUp automatically.

## Grammar

The tree-sitter grammar lives in its own repository (standard Zed layout, like `tree-sitter-toml`):

**https://github.com/TextNet-Foundation/tree-sitter-tmkup**

`extension.toml` pins it via `[grammars.tmkup] repository + commit`.

## Preview

Zed extensions cannot open preview panes (the `zed_extension_api` has no webview/preview hooks — the eye icon is a core-editor feature for Markdown and a few built-in languages). To preview a `.tmkup` file as it will look in TNet, use the bundled script, which serves the file's directory with a local `tmutp-server` and opens it in **TBrowser** (the TNet terminal browser that renders TMkUp):

```bash
./scripts/preview.sh path/to/file.tmkup
```

Environment variables: `TMUTP_SERVER` (path to `tmutp-server` binary), `TBROWSER` (path to `tbrowser`), `TMKUP_PREVIEW_PORT` (default `18100`). The server stops when TBrowser exits.

## Error checking

No LSP is needed: Zed compiles an `(ERROR) @error` query for every grammar and highlights those ranges automatically. The quality of diagnostics is exactly the quality of the grammar — a broken construct in a `.tmkup` file shows up as a red squiggle in Zed.

## License

GPL-3.0-or-later.

----

# Русская версия

Подсветка синтаксиса **TMkUp v2.1** — языка разметки текстовой сети TNet — в редакторе [Zed](https://zed.dev).

Расширение только про грамматику: **без LSP, без языкового сервера**. Синтаксические ошибки Zed показывает сам — красной волнистой линией на узлах `ERROR` дерева tree-sitter (см. [Проверка ошибок](#проверка-ошибок)).

TMkUp — это язык разметки (plain-text markup), а не скриптовый язык и не HTML: документ `.tmkup` — обычный текст с разметкой, который рендерят TNet-клиенты (например, TBrowser).

## Возможности

- Подсветка конструкций TMkUp v2.1:
  - блоки метаданных (`---tmk-meta` … `---tmk-meta`), ключи и значения
  - заголовки (`# H1 #` … `###### H6 ######`)
  - стили текста (`*курсив*`, `**жирный**`, `***жирный курсив***`, `~~зачёркнутый~~`, `==выделение==`, `^верхний^`, `~нижний~`)
  - ANSI-цвета (`{red}…{/red}`, `{bg-blue}…{/bg-blue}`, яркие варианты `{bred}`, `{bg-bred}`, сброс `{/}`)
  - переменные (`{{ имя }}`)
  - списки (маркированные, нумерованные, определений) и задачи (`[ ]`, `[x]`, `[~]`)
  - ссылки `[текст](url)` и картинки `![alt](url {height=90})`
  - инлайн-код и блоки кода (``` ```lang ```)
  - блоки: info (`!!!`), цветной (`%%`), спойлер (`???`), формы (`@@`) с атрибутами
  - цитаты (`>`), таблицы (`| a | b |`), сноски (`[^1]`), комментарии (`//`, `/* */`)
- Парные скобки и автоотступы

## Установка

### Из каталога расширений Zed

```text
zed: extensions → поиск по «TMkUp»
```

### Локальная разработка

```bash
git clone https://github.com/TextNet-Foundation/Zed-TMkUp-Language-Support.git
# установить как dev-расширение:
zed: install dev extension → выбрать склонированный каталог
# или положить/сослать его в рабочий каталог расширений Zed:
#   ~/.local/share/zed/extensions/work/tmkup
```

Файлы `.tmkup` и `.tmk` определяются как TMkUp автоматически.

## Грамматика

Грамматика tree-sitter живёт в отдельном репозитории (стандартная схема Zed, как у `tree-sitter-toml`):

**https://github.com/TextNet-Foundation/tree-sitter-tmkup**

В `extension.toml` она закреплена через `[grammars.tmkup] repository + commit`.

## Предпросмотр

Расширения Zed не могут открывать preview-панели: в `zed_extension_api` нет хуков webview/preview (глазик — фича ядра редактора для Markdown и встроенных языков). Чтобы посмотреть файл `.tmkup` так, как он будет выглядеть в TNet, используйте скрипт из комплекта: он поднимает локальный `tmutp-server`, раздающий каталог файла, и открывает его в **TBrowser** (терминальном браузере TNet, который рендерит TMkUp):

```bash
./scripts/preview.sh путь/к/файлу.tmkup
```

Переменные окружения: `TMUTP_SERVER` (путь к бинарнику `tmutp-server`), `TBROWSER` (путь к `tbrowser`), `TMKUP_PREVIEW_PORT` (по умолчанию `18100`). Сервер останавливается при закрытии TBrowser.

## Проверка ошибок

LSP не нужен: Zed сам собирает для каждой грамматики запрос `(ERROR) @error` и подсвечивает эти диапазоны. Качество диагностики полностью определяется качеством грамматики — ошибочный синтаксис в `.tmkup` сразу виден в Zed красным.

## Лицензия

GPL-3.0-or-later.
