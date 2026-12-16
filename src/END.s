; END | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
world_x              = $0000
world_y              = $0001
print_inline         = $4006
map_cell             = $4015
update_view          = $A900
load_file            = $B703

sound_24             = $4024
sound_2a             = $402A
random_byte          = $4048
.org $8900

; Scatter $74 cells through the map, redraw and load the last world from /PLAYER.
victory:
        jsr print_inline
        .byte $8D,$8D
        high_text "     MINAX IS DEAD!!"
        .byte $8D
        high_text "ALL HER WORKS SHALL DIE!"
        .byte $8D
        .byte $00
        lda #$40
        sta $F0

destruction_frame:
        jsr sound_24
        lda #$40
        sta $F1

scatter_cell:
        jsr random_byte
        and #$3F
        sta $F4
        jsr random_byte
        and #$3F
        sta $F5
        jsr map_cell
        lda #$74
        sta ($06),y
        inc $DE
        inc $DE
        inc $DE
        dec $F1
        bne scatter_cell
        jsr update_view
        lda $DF
        adc #$09
        sta $DF
        dec $F0
        bne destruction_frame
        jsr print_inline
        .byte $8D
        high_text "YOU FEEL A STRANGE FORCE!"
        .byte $00
        jsr sound_2a
        jsr load_file
        .byte "M/AP.30",0
        jsr sound_2a
        jsr print_inline
        .byte $8D,$8D
        high_text "You have saved the universe,"
        .byte $8D
        high_text "and completed Ultima ][! Seek"
        .byte $8D
        high_text "now to conquer wicked EXODUS,"
        .byte $8D,$00
        jsr print_inline
        high_text "found in Ultima III!"
        .byte $00
        lda #$FF
        sta $10
        lda #$28
        sta $11
        lda #$00
        sta world_x
        sta world_y

; Wrap Y at 64 and increment X every fourth row. No return to the command loop.
scroll_world:
        clc
        lda world_y
        adc #$01
        and #$3F
        sta world_y
        lsr a
        bcs L8A36
        lsr a
        bcs L8A36
        lda world_x
        adc #$01
        and #$3F
        sta world_x

L8A36:
        jsr update_view
        jmp scroll_world
