; Store printable Apple text. Callers supply control codes and the terminator.
.macro high_text literal
    .repeat .strlen(literal), index
        .byte .strat(literal, index) | $80
    .endrepeat
.endmacro
