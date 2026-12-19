; The pieces of an HTML file that are in another language, from the query that comes with
; tree-sitter-html 0.23.2 (LICENSE). Each is coloured by the plugin that has its language,
; if there is one: CSS is in this one, JavaScript and JSON are not.

((style_element (raw_text) @injection.content)
 (#set! injection.language "css"))

; Data for a script: type="application/json", "application/ld+json", "importmap". Before the
; other scripts: of two patterns for the same piece, the first one wins.
((script_element
  (start_tag
    (attribute
      (attribute_name) @_name
      [(attribute_value) @_type (quoted_attribute_value (attribute_value) @_type)]))
  (raw_text) @injection.content)
 (#match? @_name "^[tT][yY][pP][eE]$")
 (#match? @_type "(json|importmap|speculationrules)$")
 (#set! injection.language "json"))

((script_element (raw_text) @injection.content)
 (#set! injection.language "javascript"))
