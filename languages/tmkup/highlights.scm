; TMkUp highlights — node names match tree-sitter-tmkup grammar.js

; metadata block ---tmk-meta ... ---tmk-meta
(metadata_marker) @keyword.directive
(metadata_key) @property
(metadata_value) @string

; headings
(heading) @markup.heading
(heading_marker) @punctuation.definition.heading

(horizontal_rule) @punctuation.definition.horizontal

; code
(code_block) @markup.raw.block
(code_line) @markup.raw.block
(code_fence_open) @punctuation.definition.raw
(code_fence_close) @punctuation.definition.raw
(inline_code) @markup.raw.inline

; blocks (!!! %% ??? @@) with attributes
(block_open) @punctuation.definition.block
(block_marker) @punctuation.definition.block
(block_close) @punctuation.definition.block
(attrs) @property
(attr_key) @variable.parameter
(attr_value) @string

; table / list / quote
(table_row) @markup.raw
(list_item) @markup.list
(list_marker) @punctuation.definition.list
(quote) @markup.quote

(comment) @comment

; footnotes
(footnote_def) @string.special
(footnote_ref) @markup.link

; links and images
(link) @markup.link
(link_text) @markup.link.label
(link_url) @markup.link.url
(image) @markup.link

; variables {{ name }}
(variable) @variable
(var_name) @variable

; ANSI colors {red} {/red} {/}
(color_tag) @punctuation.definition.tag
(color_name) @constant.character
(color_close) @punctuation.definition.tag

; inline styles: *** ** * ~~ == ^ ~
(style "***" @markup.bold.italic)
(style "**" @markup.bold)
(style "*" @markup.italic)
(style "~~" @markup.strikethrough)
(style "==" @markup.highlight)
(style "^" @markup.superscript)
(style "~" @markup.subscript)
