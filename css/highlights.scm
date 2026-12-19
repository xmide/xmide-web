; What to colour in a CSS file, from the query that comes with tree-sitter-css 0.25.0
; (LICENSE). The first part of a capture's name is what xmide goes by. Of several patterns
; for the same text, the last one wins.

; What a rule is for

[(tag_name) (nesting_selector) (universal_selector) (namespace_name)] @type
[(class_name) (id_name) (attribute_name)] @attribute
(pseudo_class_selector (class_name) @keyword)
(pseudo_element_selector (tag_name) @keyword)
(attribute_selector (plain_value) @string)

; Properties and their values. A number has its unit in it.

[(property_name) (feature_name)] @property
[(plain_value) (color_value) (keyword_query) (keyframes_name)] @constant
[(integer_value) (float_value)] @number
(string_value) @string
(escape_sequence) @escape
(function_name) @function
; Those the file names itself, as --main-colour.
((plain_value) @variable (#match? @variable "^--"))

; Keywords

[
  "@charset" "@import" "@keyframes" "@media" "@namespace" "@scope" "@supports"
  "and" "not" "of" "only" "or" "selector"
] @keyword
[(at_keyword) (from) (to) (important) (important_value)] @keyword

[(comment) (js_comment)] @comment

; Punctuation

["~" ">" "+" "-" "*" "/" "|" "=" "^=" "|=" "~=" "$=" "*="] @operator
["#" "," "." ":" "::" ";"] @punctuation.delimiter
["{" "}" "(" ")" "[" "]"] @punctuation.bracket
