" Splits the stock syntax groups where VS Code's Rust grammar tells keywords apart, and adds punctuation.
syn keyword rustDeclaration let extern
syn keyword rustDeclaration pub nextgroup=rustPubScope skipwhite skipempty
syn keyword rustDeclaration mod trait nextgroup=rustIdentifier skipwhite skipempty
syn keyword rustKeyword move ref as
syn keyword rustSelf Self super
syn match rustPunctuation /[][(),;:.]/ display
" Braces are the stock fold region with a color; a plain match on them would break syntax folding.
syn region rustFoldBraces matchgroup=rustPunctuation start="{" end="}" transparent fold
hi def link rustDeclaration Keyword
hi def link rustPunctuation Delimiter
