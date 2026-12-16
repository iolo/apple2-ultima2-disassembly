; BIOS.SUBS | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
print_inline         = $4006
player               = $4E00
set_prefix           = $B70F
keyboard             = $C000
strobe               = $C010
speaker              = $C030
graphics             = $C050
page_one             = $C054
hires                = $C057

print_sex            = $400C
item_name            = $4012
class_index          = $4E11
race_index           = $4E12
exp_hi               = $4E20
.org $9700

print_ax:
        jmp L9A41

L9703:
        jmp L9A7B

; BIOS vector. Uses the $20..23 window and resets text position.
clear_window:
        jmp L99E8

delay:
        jmp L9B00

read_key:
        jmp wait_key

print_number:
        jmp L9A4D

put_char:
        jmp L98BC

inverse_on:
        jmp L9A72

inverse_off:
        jmp L9A76

init_screen:
        jmp setup_hgr

save_speed:
        jmp slow_for_timing

restore_speed:
        jmp restore_timing

poll_key:
        jmp keyboard_poll

select_player:
        jmp player_prompt

select_galactic:
        jmp galactic_prompt

draw_frame:
        jmp L9C5F

show_floor_map:
        jmp map_with_heading

show_ztats:
        jmp stats_window

; A is the keyboard latch. Clear strobe, translate alternate movement keys, return A.
normalize_key:
        jmp translate_key

clear_to_edge:
        jmp L9A2B

; 192 low then 192 high HGR address bytes
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $80, $80, $80, $80  ;   ............
        .byte $80, $80, $80, $80, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $80, $80, $80, $80, $80, $80, $80, $80, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $80, $80, $80, $80, $80, $80, $80, $80  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $80, $80, $80, $80  ;   ............
        .byte $80, $80, $80, $80, $28, $28, $28, $28, $28, $28, $28, $28  ;   ....((((((((
        .byte $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $28, $28, $28, $28  ;   ((((((((((((
        .byte $28, $28, $28, $28, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8  ;   ((((((((((((
        .byte $28, $28, $28, $28, $28, $28, $28, $28, $A8, $A8, $A8, $A8  ;   ((((((((((((
        .byte $A8, $A8, $A8, $A8, $28, $28, $28, $28, $28, $28, $28, $28  ;   ((((((((((((
        .byte $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $50, $50, $50, $50  ;   ((((((((PPPP
        .byte $50, $50, $50, $50, $D0, $D0, $D0, $D0, $D0, $D0, $D0, $D0  ;   PPPPPPPPPPPP
        .byte $50, $50, $50, $50, $50, $50, $50, $50, $D0, $D0, $D0, $D0  ;   PPPPPPPPPPPP
        .byte $D0, $D0, $D0, $D0, $50, $50, $50, $50, $50, $50, $50, $50  ;   PPPPPPPPPPPP
        .byte $D0, $D0, $D0, $D0, $D0, $D0, $D0, $D0, $50, $50, $50, $50  ;   PPPPPPPPPPPP
        .byte $50, $50, $50, $50, $D0, $D0, $D0, $D0, $D0, $D0, $D0, $D0  ;   PPPPPPPPPPPP
        .byte $20, $24, $28, $2C, $30, $34, $38, $3C, $20, $24, $28, $2C  ;    $(,048< $(,
        .byte $30, $34, $38, $3C, $21, $25, $29, $2D, $31, $35, $39, $3D  ;   048<!%)-159=
        .byte $21, $25, $29, $2D, $31, $35, $39, $3D, $22, $26, $2A, $2E  ;   !%)-159="&*.
        .byte $32, $36, $3A, $3E, $22, $26, $2A, $2E, $32, $36, $3A, $3E  ;   26:>"&*.26:>
        .byte $23, $27, $2B, $2F, $33, $37, $3B, $3F, $23, $27, $2B, $2F  ;   #'+/37;?#'+/
        .byte $33, $37, $3B, $3F, $20, $24, $28, $2C, $30, $34, $38, $3C  ;   37;? $(,048<
        .byte $20, $24, $28, $2C, $30, $34, $38, $3C, $21, $25, $29, $2D  ;    $(,048<!%)-
        .byte $31, $35, $39, $3D, $21, $25, $29, $2D, $31, $35, $39, $3D  ;   159=!%)-159=
        .byte $22, $26, $2A, $2E, $32, $36, $3A, $3E, $22, $26, $2A, $2E  ;   "&*.26:>"&*.
        .byte $32, $36, $3A, $3E, $23, $27, $2B, $2F, $33, $37, $3B, $3F  ;   26:>#'+/37;?
        .byte $23, $27, $2B, $2F, $33, $37, $3B, $3F, $20, $24, $28, $2C  ;   #'+/37;? $(,
        .byte $30, $34, $38, $3C, $20, $24, $28, $2C, $30, $34, $38, $3C  ;   048< $(,048<
        .byte $21, $25, $29, $2D, $31, $35, $39, $3D, $21, $25, $29, $2D  ;   !%)-159=!%)-
        .byte $31, $35, $39, $3D, $22, $26, $2A, $2E, $32, $36, $3A, $3E  ;   159="&*.26:>
        .byte $22, $26, $2A, $2E, $32, $36, $3A, $3E, $23, $27, $2B, $2F  ;   "&*.26:>#'+/
        .byte $33, $37, $3B, $3F, $23, $27, $2B, $2F, $33, $37, $3B, $3F  ;   37;?#'+/37;?

L98BC:
        php
        pha
        sta $98C6
        tya
        pha
        txa
        pha
        lda #$FF
        jsr write_character
        pla
        tax
        pla
        tay
        pla
        plp
        rts

write_character:
        cmp #$88
        beq L990C
        cmp #$87
        beq L9913
        cmp #$8A
        beq L98FF
        cmp #$8D
        beq L98F4
        pha
        lda $24
        cmp $21
        beq L98ED
        bcc L98ED
        jsr L98F4

L98ED:
        pla
        jsr draw_glyph
        inc $24
        rts

L98F4:
        lda $24
        cmp #$27
        bne L98FB
        rts

L98FB:
        lda $20
        sta $24

L98FF:
        lda $25
        cmp $23
        bcc L9909
        jsr L9927
        rts

L9909:
        inc $25
        rts

L990C:
        lda $24
        beq L9912
        dec $24

L9912:
        rts

L9913:
        jsr save_speed
        ldy #$32

L9918:
        pha
        pla
        dex
        bne L9918
        bit speaker
        dey
        bne L9918
        jsr restore_speed
        rts

L9927:
        lda $22
        asl a
        asl a
        asl a
        tax
        lda $23
        asl a
        asl a
        asl a
        sta $996C
        adc #$08
        sta $998B
        lda $21
        sec
        sbc $20
        sta $9960
        clc

L9943:
        lda $973C,x
        adc $20
        sta $9965
        lda $97FC,x
        sta $9966
        lda $9744,x
        adc $20
        sta $9962
        lda $9804,x
        sta $9963
        ldy #$00

L9961:
        lda $FFFF,y
        sta $FFFF,y
        dey
        bpl L9961
        inx
        cpx #$00
        bcc L9943
        clc

L9970:
        lda $973C,x
        adc $20
        sta $9984
        lda $97FC,x
        sta $9985
        lda #$80
        ldy $9960

L9983:
        sta $FFFF,y
        dey
        bpl L9983
        inx
        cpx #$00
        bcc L9970
        rts

; A selects a glyph. X alternates paired control glyphs on odd columns.
; Patch the source to $AB00+8*X and the destination to scanline 8*row+7, plus column.
draw_glyph:
        tax
        cmp #$20
        bcs L999A
        lda $24
        lsr a
        bcc L999A
        inx

L999A:
        lda $25
        asl a
        asl a
        asl a
        tay
        lda $9743,y
        adc $24
        sta $99DA
        lda $9803,y
        sta $99DB
        stx $99D5
        lda #$00
        asl $99D5
        rol a
        asl $99D5
        rol a
        asl $99D5
        rol a
        adc #$AB
        sta $99D6
        lda $DD
        cmp #$FF
        lda #$00
        bcs L99CE
        lda #$7F

L99CE:
        sta $99D8
        sec
        ldy #$07

; Read bottom to top. XOR immediate is patched for inverse text. Move up by $400 each time.
glyph_row:
        lda $FFFF,y
        eor #$FF
        sta $FFFF
        lda $99DB
        sbc #$04
        sta $99DB
        dey
        bpl glyph_row
        rts

L99E8:
        lda $22
        sta $25
        lda $20
        sta $24
        jsr L9A2B
        lda $25
        asl a
        asl a
        asl a
        adc #$08
        tay
        lda $23
        asl a
        asl a
        asl a
        adc #$08
        sta $9A0B
        lda $21
        sta $9A24

L9A0A:
        cpy #$FF
        bcs L9A2A
        lda $973C,y
        sta $9A21
        lda $97FC,y
        sta $9A22
        lda #$80
        ldx $20
        dex

L9A1F:
        inx
        sta $FFFF,x
        cpx #$FF
        bcc L9A1F
        iny
        bne L9A0A

L9A2A:
        rts

L9A2B:
        lda $24
        pha

L9A2E:
        cmp $21
        beq L9A34
        bcs L9A3D

L9A34:
        lda #$A0
        jsr write_character
        lda $24
        bne L9A2E

L9A3D:
        pla
        sta $24
        rts

L9A41:
        cmp #$00
        beq L9A4C
        jsr L9A4D
        txa
        jmp L9A57

L9A4C:
        txa

L9A4D:
        cmp #$0A
        bcs L9A54
        jmp L9A64

L9A54:
        jmp L9A57

L9A57:
        pha
        pha
        lsr a
        lsr a
        lsr a
        lsr a
        jsr L9A64
        pla
        and #$0F

; BIT zp opcode consumes PHA on fallthrough to the single digit path
        .byte $24  ;   $

L9A64:
        pha
        cmp #$0A
        bcc L9A6B
        adc #$06

L9A6B:
        adc #$B0
        jsr put_char
        pla
        rts

L9A72:
        ldy #$3F
        bne L9A78

L9A76:
        ldy #$FF

L9A78:
        sty $DD
        rts

L9A7B:
        rts

; File +$037C, 132 unclassified bytes
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ; ? ............

L9B00:
        bit $E0
        bmi L9B12
        sta $9B11
        lda $C036
        pha
        and #$7F
        sta $C036
        lda #$FF

L9B12:
        sec

L9B13:
        pha

L9B14:
        sbc #$01
        bne L9B14
        pla
        sbc #$01
        bne L9B13
        bit $E0
        bmi L9B27
        pla
        sta $C036
        lda #$00

L9B27:
        rts

; Blink by reversing the cell while incrementing $DE/DF. Return a high-bit key and clear strobe.
wait_key:
        stx $9B3D
        jsr invert_cursor

L9B2E:
        inc $DE
        bne L9B34
        inc $DF

L9B34:
        bit keyboard
        bpl L9B2E
        jsr invert_cursor
        ldx #$FF
        lda keyboard
        cmp #$E0
        bcc L9B47
        and #$DF

L9B47:
        bit strobe
        rts

invert_cursor:
        lda $25
        asl a
        asl a
        asl a
        tax
        ldy #$08

L9B53:
        lda $973C,x
        adc $24
        sta $9B68
        sta $9B6D
        lda $97FC,x
        sta $9B69
        sta $9B6E
        lda $FFFF
        eor #$7F
        sta $FFFF
        inx
        dey
        bne L9B53
        rts

setup_hgr:
        bit $C081
        bit $C081
        lda $FBB3
        cmp #$06
        sec
        bne L9B85
        jsr $FE1F

L9B85:
        ror $E0
        bmi L9B8E
        lda $C036
        sta $E1

L9B8E:
        lda #$00
        sta $22
        sta $20
        lda #$27
        sta $21
        lda #$17
        sta $23
        jsr L9A76
        jsr L99E8
        bit $C052
        bit page_one
        bit hires
        bit graphics
        rts

slow_for_timing:
        bit $E0
        bmi L9BBD
        lda $C036
        sta $E1
        and #$7F
        sta $C036

L9BBD:
        rts

restore_timing:
        bit $E0
        bmi speed_done
        lda $C036
        bit $E1
        bmi fast_mode
        and #$7F
        .byte $2C ; BIT abs skips ORA on the slow path
fast_mode:
        ora #$80
        sta $C036

speed_done:
        rts

; Return the latch in A. If bit 7 was set, acknowledge it and fold lowercase. PLA restores N/Z.
keyboard_poll:
        lda keyboard
        bpl L9BE0
        sta strobe
        cmp #$E0
        bcc L9BE0
        and #$DF

L9BE0:
        pha
        pla
        rts

player_prompt:
        jsr set_prefix
.ifdef SINGLE_DISK
        .byte "/U2/PLY",0
.else
        .byte "/PLAYER",0
.endif
        bcc L9C1E
        lda $24
        pha
        jsr print_inline
        high_text "(Insert Player Disk)"
        .byte $00
        bit strobe

L9C0E:
        jsr keyboard_poll
        cmp #$9B
        bne L9C0E
        pla
        sta $24
        jsr L9A2B
        jmp player_prompt

L9C1E:
        rts

galactic_prompt:
        jsr set_prefix
.ifdef SINGLE_DISK
        .byte "/U2/SPACE",0
.else
        .byte "/GALACTIC",0
.endif
        bcc L9C5E
        lda $24
        pha
        jsr print_inline
        high_text "(Insert Galactic Disk)"
        .byte $00
        bit strobe

L9C4E:
        jsr keyboard_poll
        cmp #$9B
        bne L9C4E
        pla
        sta $24
        jsr L9A2B
        jmp galactic_prompt

L9C5E:
        rts

L9C5F:
        lda $21
        pha
        lda #$27
        sta $21
        lda #$00
        sta $25
        sta $24
        lda #$10
        jsr write_character
        lda #$26

L9C73:
        pha
        lda #$04
        jsr write_character
        pla
        sec
        sbc #$01
        bne L9C73
        lda #$12
        jsr write_character

L9C84:
        inc $25
        lda #$00
        sta $24
        lda #$0A
        jsr write_character
        lda #$27
        sta $24
        lda #$08
        jsr write_character
        lda $25
        cmp #$12
        bcc L9C84
        inc $25
        lda #$00
        sta $24
        lda #$04
        jsr write_character
        lda #$1D

L9CAB:
        pha
        lda #$06
        jsr write_character
        pla
        sec
        sbc #$01
        bne L9CAB
        lda #$02
        jsr write_character
        lda #$08

L9CBE:
        pha
        lda #$06
        jsr write_character
        pla
        sec
        sbc #$01
        bne L9CBE
        lda #$04
        jsr write_character

L9CCF:
        lda #$1E
        sta $24
        inc $25
        lda #$0C
        jsr write_character
        lda $25
        cmp #$17
        bcc L9CCF
        pla
        sta $21
        rts

map_with_heading:
        lda $03
        beq L9CF1
        ldx #$32
        asl a
        bcs L9CF9
        ldx #$34
        bne L9CF9

L9CF1:
        ldx #$36
        bit $02
        bmi L9CF9
        ldx #$37

L9CF9:
        stx $9D1D
        txa
        eor #$20
        sta $9D1F
        lda $24
        pha
        lda $25
        pha
        jsr draw_floor_plan
        lda $00
        and #$0F
        clc
        adc #$0C
        sta $24
        lda $01
        and #$0F
        adc #$02
        sta $25

L9D1C:
        lda #$FF
        eor #$FF
        sta $9D1D
        jsr draw_glyph
        lda #$00
        jsr delay
        bit keyboard
        bpl L9D1C
        bit strobe
        pla
        sta $25
        pla
        sta $24
        rts

; loop counters at $9D3A/B
        .byte $00, $00  ;   ..

draw_floor_plan:
        lda #$00
        sta $9D3A
        sta $9D3B

L9D44:
        lda $9D3A
        clc
        adc #$0C
        sta $24
        lda $9D3B
        adc #$02
        sta $25
        jsr floor_glyph
        jsr draw_glyph
        inc $9D3A
        lda $9D3A
        eor #$10
        bne L9D44
        sta $9D3A
        inc $9D3B
        lda $9D3B
        cmp #$10
        bcc L9D44
        rts

; Use $F6 to patch the source page, then index one of 256 cells with the row and column counters.
floor_glyph:
        lda $F6
        clc
        adc #$10
        sta $9D87
        lda $9D3B
        asl a
        asl a
        asl a
        asl a
        clc
        adc $9D3A
        tay
        lda $FF00,y
        and #$F0
        bmi L9DA8
        ldx #$20
        and #$70
        beq L9DB6
        ldx #$24
        and #$30
        beq L9DB6
        ldx #$2C
        cmp #$30
        beq L9DB6
        ldx #$2D
        and #$20
        bne L9DB6
        ldx #$2B
        bne L9DB6

L9DA8:
        ldx #$2A
        and #$60
        beq L9DB6
        ldx #$2F
        and #$20
        bne L9DB6
        ldx #$22

L9DB6:
        txa
        rts

stats_window:
        jsr print_inline
        high_text "Ztats"
        .byte $00
        lda $25
        pha
        lda $24
        pha
        lda $22
        pha
        lda $23
        pha
        lda $21
        pha
        lda $20
        pha
        lda #$01
        sta $22
        sta $20
        lda #$26
        sta $21
        lda #$12
        sta $23
        jsr L99E8
        dec $25
        ldy #$01

L9DE8:
        iny
        lda $4DFE,y
        bne L9DE8
        tya
        lsr a
        eor #$FF
        adc #$14
        sta $24
        lda #$1E
        jsr put_char
        ldy #$00

L9DFD:
        lda player,y
        beq L9E08
        jsr put_char
        iny
        bne L9DFD

L9E08:
        lda #$1C
        jsr put_char
        lda #$02
        sta $24
        inc $25
        inc $25
        jsr print_inline
        high_text "A Level "
        .byte $00
        lda exp_hi
        jsr print_number
        lda #$A0
        jsr put_char
        jsr print_sex
        lda #$A0
        jsr put_char
        lda race_index
        clc
        adc #$44
        jsr item_name
        lda #$A0
        jsr put_char
        lda class_index
        clc
        adc #$48
        jsr item_name
        jsr print_inline
        .byte $8D,$8D
        high_text " WEAPON: "
        .byte $00
        lda $4E2B
        clc
        adc #$13
        jsr item_name
        ldx #$1A
        stx $24
        jsr print_inline
        high_text "Torches-"
        .byte $00
        lda $4E2E
        jsr print_number
        jsr print_inline
        .byte $8D
        high_text " ARMOUR: "
        .byte $00
        lda $4E2C
        clc
        adc #$1D
        jsr item_name
        ldx #$1D
        stx $24
        jsr print_inline
        high_text "Keys-"
        .byte $00
        lda $4E2F
        jsr print_number
        jsr print_inline
        .byte $8D
        high_text "  SPELL: "
        .byte $00
        lda $4E2D
        clc
        adc #$24
        jsr item_name
        ldx #$1C
        stx $24
        jsr print_inline
        high_text "Tools-"
        .byte $00
        lda $4E30
        jsr print_number
        jsr print_inline
        .byte $8D,$8D
        high_text " Strength-     Agility-     Wisdom-"
        .byte $8D
        high_text " Charisma-     Stamina-     Intel.-"
        .byte $00
        ldx #$05

L9F1D:
        lda $A0D0,x
        sta $24
        lda $A0D6,x
        sta $25
        ldy $A0DC,x
        lda player,y
        jsr print_number
        dex
        bpl L9F1D
        lda #$0B
        sta $25
        lda #$02
        sta $24
        jsr L9A72
        jsr print_inline
        high_text " Weapons: "
        .byte $00
        lda #$10
        sta $25
        lda #$02
        sta $24
        jsr print_inline
        high_text " Armour: "
        .byte $00
        jsr L9A76
        lda #$0B
        sta $25
        lda #$0D
        sta $24
        ldx #$01

L9F6E:
        lda $4E40,x
        beq L9F9F
        stx $F0
        lda $A0E1,x
        clc
        adc $24
        cmp $21
        bcc L9F84
        jsr L98F4
        inc $24

L9F84:
        lda $F0
        clc
        adc #$13
        jsr item_name
        jsr print_inline
        high_text "s-"
        .byte $00
        ldx $F0
        lda $4E40,x
        jsr print_number
        lda #$A0
        jsr put_char

L9F9F:
        inx
        cpx #$0A
        bcc L9F6E
        lda #$10
        sta $25
        lda #$0C
        sta $24
        ldx #$01

L9FAE:
        lda $4E60,x
        beq L9FDE
        stx $F0
        lda $A0EA,x
        clc
        adc $24
        cmp $21
        bcc L9FC4
        jsr L98F4
        inc $24

L9FC4:
        lda $F0
        clc
        adc #$1D
        jsr item_name
        jsr print_inline
        high_text "-"
        .byte $00
        ldx $F0
        lda $4E60,x
        jsr print_number
        lda #$A0
        jsr put_char

L9FDE:
        inx
        cpx #$07
        bcc L9FAE
        bit strobe

L9FE6:
        jsr poll_key
        bpl L9FE6
        jsr clear_window
        dec $25
        lda #$07
        sta $24
        lda #$04
        jsr put_char
        jsr put_char
        jsr put_char
        jsr put_char
        lda #$1E
        jsr put_char
        jsr print_inline
        high_text " Items & Spells "
        .byte $00
        lda #$1C
        jsr put_char
        lda #$04
        jsr put_char
        jsr put_char
        jsr put_char
        jsr put_char
        lda #$8D
        jsr put_char
        jsr put_char
        ldx #$00

LA038:
        lda $4EA0,x
        beq LA05D
        inc $24
        stx $F0
        txa
        clc
        adc #$2E
        jsr item_name
        jsr print_inline
        high_text "s-"
        .byte $00
        ldx $F0
        lda $4EA0,x
        jsr print_number
        lda #$8D
        jsr put_char
        ldx $F0

LA05D:
        inx
        cpx #$10
        bcc LA038
        lda #$02
        sta $25
        ldx #$01

LA068:
        lda $4E80,x
        beq LA08F
        stx $F0
        lda #$15
        sta $24
        txa
        clc
        adc #$24
        jsr item_name
        jsr print_inline
        high_text "s-"
        .byte $00
        ldx $F0
        lda $4E80,x
        jsr print_number
        lda #$8D
        jsr put_char
        ldx $F0

LA08F:
        inx
        cpx #$0A
        bcc LA068
        bit strobe

LA097:
        jsr poll_key
        bpl LA097
        ldx #$00
        lda #$FF

LA0A0:
        sta $4B00,x
        sta $4C00,x
        dex
        bne LA0A0
        stx $25
        lda #$01
        sta $24
        lda #$26

LA0B1:
        pha
        lda #$04
        jsr write_character
        pla
        sec
        sbc #$01
        bne LA0B1
        pla
        sta $20
        pla
        sta $21
        pla
        sta $23
        pla
        sta $22
        pla
        sta $24
        pla
        sta $25
        rts

; indexed display parameters used by $9DB8 and callees
        .byte $0B, $18, $24, $0B, $18, $24, $08, $08, $08, $09, $09, $09  ;   ..$..$......
        .byte $15, $16, $19, $18, $17, $1A, $0B, $09, $08, $08, $0A, $10  ;   ............
        .byte $10, $0B, $10, $09, $0B, $09, $09, $0B, $09  ;   .........

translate_key:
        sta strobe
        cmp #$8A
        bne LA0FB
        lda #$AF
        rts

LA0FB:
        cmp #$8B
        bne LA102
        lda #$8D
        rts

LA102:
        cmp #$BB
        bne LA109
        lda #$88
        rts

LA109:
        cmp #$A7
        bne LA110
        lda #$95
        rts

LA110:
        cmp #$DB
        bne LA117
        lda #$8D
        rts

LA117:
        cmp #$E0
        bcc LA11D
        and #$DF

LA11D:
        pha
        pla
        rts
