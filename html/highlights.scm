; What to colour in an HTML file, from the query that comes with tree-sitter-html 0.23.2
; (LICENSE). The first part of a capture's name is what xmide goes by. Of several patterns
; for the same text, the last one wins. The text between the tags has no colour.

(doctype) @keyword

[(tag_name) (erroneous_end_tag_name)] @type
(attribute_name) @attribute
[(attribute_value) (quoted_attribute_value)] @string
; &amp; &#233;
(entity) @escape

(comment) @comment

"=" @operator
["<" ">" "</" "/>" "<!"] @punctuation.delimiter
