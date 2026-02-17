; highlights.scm — Tree-sitter highlight queries for Rholang

; ──────────────────────────────────────────────
; Keywords
; ──────────────────────────────────────────────

; Process constructors
"new" @keyword
"in" @keyword
"contract" @keyword
"for" @keyword
"select" @keyword
"match" @keyword
"if" @keyword
"else" @keyword
"let" @keyword

; Bundle keywords
(bundle_write) @keyword
(bundle_read) @keyword
(bundle_equiv) @keyword
(bundle_read_write) @keyword

; Logical keywords
"not" @keyword.operator
"and" @keyword.operator
"or" @keyword.operator
"matches" @keyword.operator

; ──────────────────────────────────────────────
; Literals
; ──────────────────────────────────────────────

(string_literal) @string
(uri_literal) @string.special
(long_literal) @number
(bool_literal) @boolean
(nil) @constant.builtin

; ──────────────────────────────────────────────
; Types
; ──────────────────────────────────────────────

(simple_type) @type.builtin
"Set" @type.builtin

; ──────────────────────────────────────────────
; Variables and names
; ──────────────────────────────────────────────

; Wildcard pattern
(wildcard) @variable.builtin

; Name declarations in `new` blocks
(name_decl
  (var) @variable.parameter)

; Contract name
(contract
  name: (var) @function)

; Method call name
(method
  name: (var) @function.method)

; Variable references (= and =*)
(var_ref
  kind: (var_ref_kind) @punctuation.special
  var: (var) @variable)

; General variables (fallback — must come after more specific matches)
(var) @variable

; ──────────────────────────────────────────────
; Operators
; ──────────────────────────────────────────────

; Send operators
(send_single) @operator
(send_multiple) @operator
"!?" @operator

; Receive/bind operators
"<-" @operator
"<=" @operator
"<<-" @operator
"=>" @operator

; Arithmetic
"+" @operator
"-" @operator
"*" @operator
"/" @operator
"%" @operator
"++" @operator
"--" @operator
"%%" @operator

; Comparison
"==" @operator
"!=" @operator
"<" @operator
"<=" @operator
">" @operator
">=" @operator

; Logical connective operators
"\\/" @operator
"/\\" @operator
"~" @operator

; Assignment
"=" @operator

; Par (parallel composition)
"|" @operator

; Concurrent composition
"&" @operator

; ──────────────────────────────────────────────
; Punctuation
; ──────────────────────────────────────────────

"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"{" @punctuation.bracket
"}" @punctuation.bracket

"," @punctuation.delimiter
";" @punctuation.delimiter
"." @punctuation.delimiter
":" @punctuation.delimiter

; Quote and eval
"@" @punctuation.special
; eval's * is captured by the "*" @operator rule above

; Rest/spread
"..." @punctuation.special

; ──────────────────────────────────────────────
; Comments
; ──────────────────────────────────────────────

(line_comment) @comment
(block_comment) @comment
