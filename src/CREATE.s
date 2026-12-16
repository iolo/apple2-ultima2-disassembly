; CREATE | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
player               = $4E00
region               = $4E13
saved_x              = $4E24
saved_y              = $4E25
clear_window         = $9706
read_key             = $970C
put_char             = $9712
poll_key             = $9724
load_at              = $B706
write_file           = $B709
chain                = $B70C
set_prefix           = $B70F
keyboard             = $C000
strobe               = $C010

print_number         = $970F
inverse_on           = $9715
inverse_off          = $9718
clear_to_edge        = $9739
sex_key              = $4E10
class_index          = $4E11
race_index           = $4E12
strength             = $4E15
agility              = $4E16
stamina              = $4E17
charisma             = $4E18
wisdom               = $4E19
intelligence         = $4E1A
hp_hi                = $4E1B
food_hi              = $4E1D
gold_hi              = $4E22
.org $6000

; Select /PLAYER. Carry set requests another disk. A nonzero first name byte rejects existing saves.
check_disk:
        jsr clear_window
        jsr set_prefix
.ifdef SINGLE_DISK
        .byte "/U2/PLY",0
.else
        .byte "/PLAYER",0
.endif
        bcc L6044

L6010:
        ldx #$06
        ldy #$0C
        jsr position
        jsr print_form
.ifdef SINGLE_DISK
        high_text "Save unavailable - press ESC"
.else
        high_text "(Insert a blank Player Disk)"
.endif
        .byte $00
        bit strobe

L603A:
        jsr poll_key
        cmp #$9B
        bne L603A
.ifdef SINGLE_DISK
        jmp return_to_menu
.else
        jmp check_disk
.endif

L6044:
        jsr clear_window
        jsr load_at
        .word $4E00
        .byte "PLAYER",0
        lda player
        bne L6010

; Restart all choices with 90 BCD points. Six two-digit fields precede sex, race, class and name.
generation:
        jsr clear_window
        jsr print_form
        high_text "           Player Generation"
        .byte $00
        jsr print_form
        .byte $0D,$0A
        high_text "     Points left to distribute : "
        .byte $00
        jsr inverse_on
        lda #$90
        sta $FA
        jsr print_number
        jsr inverse_off
        jsr clear_to_edge
        jsr print_form
        .byte $0D,$0A
        high_text "           Strength......."
        .byte $0D
        high_text "           Agility........"
        .byte $0D
        high_text "           Stamina........"
        .byte $0D
        high_text "           Charisma......."
        .byte $0D
        high_text "           Wisdom........."
        .byte $0D
        high_text "           Intelligence..."
        .byte $0D,$0A
        high_text "   "
        .byte $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0  ; inline
        high_text " M/F-"
        .byte $0D
        high_text "               Race-"
        .byte $0D
        high_text "               Type-"
        .byte $0D
        .byte $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0  ; inline
        high_text "   Name-"
        .byte $0D,$0A
        high_text "          Satisfactory (Y/N)-"
        .byte $0D,$0A
        high_text "        RACES:         TYPES:"
        .byte $0D
        high_text "         1-Human        1-Fighter"
        .byte $0D
        high_text "         2-Elf          2-Cleric"
        .byte $0D
        high_text "         3-Dwarf        3-Wizard"
        .byte $0D
        high_text "         4-Hobbit       4-Thief"
        .byte $00
        ldy #$04
        ldx #$1A
        jsr position
        jsr read_bcd
        sta strength
        jsr spend_points
        ldy #$05
        ldx #$1A
        jsr position
        jsr read_bcd
        sta agility
        jsr spend_points
        ldx #$1A
        ldy #$06
        jsr position
        jsr read_bcd
        sta stamina
        jsr spend_points
        ldy #$07
        ldx #$1A
        jsr position
        jsr read_bcd
        sta charisma
        jsr spend_points
        ldx #$1A
        ldy #$08
        jsr position
        jsr read_bcd
        sta wisdom
        jsr spend_points
        ldx #$1A
        ldy #$09
        jsr position
        jsr read_bcd
        sta intelligence
        jsr spend_points
        ldx #$14
        ldy #$0B
        jsr position

choose_sex:
        jsr read_key
        sta sex_key
        cmp #$CD
        bne L6304
        jsr print_form
        high_text "MALE"
        .byte $00
        lda strength
        sed
        clc
        adc #$05
        cld
        sta strength
        ldx #$1A
        ldy #$04
        jsr position
        lda strength
        jsr print_number
        jmp choose_race

L6304:
        cmp #$C6
        bne choose_sex
        jsr print_form
        high_text "FEMALE"
        .byte $00
        lda charisma
        sed
        clc
        adc #$10
        cld
        sta charisma
        ldx #$1A
        ldy #$07
        jsr position
        lda charisma
        jsr print_number

choose_race:
        ldx #$14
        ldy #$0C
        jsr position
        jsr read_key
        sta race_index
        cmp #$B1
        bne L635F
        jsr print_form
        high_text "HUMAN"
        .byte $00
        lda intelligence
        sed
        clc
        adc #$05
        cld
        sta intelligence
        ldx #$1A
        ldy #$09
        jsr position
        lda intelligence
        jsr print_number
        jmp choose_class

L635F:
        cmp #$B2
        bne L6385
        jsr print_form
        high_text "ELF"
        .byte $00
        lda agility
        sed
        clc
        adc #$05
        cld
        sta agility
        ldx #$1A
        ldy #$05
        jsr position
        lda agility
        jsr print_number
        jmp choose_class

L6385:
        cmp #$B3
        bne L63AD
        jsr print_form
        high_text "DWARF"
        .byte $00
        lda strength
        sed
        clc
        adc #$05
        cld
        sta strength
        ldx #$1A
        ldy #$04
        jsr position
        lda strength
        jsr print_number
        jmp choose_class

L63AD:
        cmp #$B4
        beq L63B4
        jmp choose_race

L63B4:
        jsr print_form
        high_text "HOBBIT"
        .byte $00
        lda wisdom
        sed
        clc
        adc #$10
        cld
        sta wisdom
        ldx #$1A
        ldy #$08
        jsr position
        lda wisdom
        jsr print_number

; CLC makes SBC subtract an extra one, converting the race key $B1..B4 to index 0..3.
; The invalid-class loop re-enters here and repeats that subtraction.
choose_class:
        clc
        lda race_index
        sbc #$B0
        sta race_index
        ldy #$0D
        ldx #$14
        jsr position
        jsr read_key
        sta class_index
        cmp #$B1
        bne L6416
        jsr print_form
        high_text "FIGHTER"
        .byte $00
        lda strength
        sed
        clc
        adc #$15
        cld
        sta strength
        ldx #$1A
        ldy #$04
        jsr position
        lda strength
        jsr print_number
        jmp finish_class

L6416:
        cmp #$B2
        bne L643F
        jsr print_form
        high_text "CLERIC"
        .byte $00
        lda wisdom
        sed
        clc
        adc #$10
        cld
        sta wisdom
        ldx #$1A
        ldy #$08
        jsr position
        lda wisdom
        jsr print_number
        jmp finish_class

L643F:
        cmp #$B3
        bne L6468
        jsr print_form
        high_text "WIZARD"
        .byte $00
        lda intelligence
        sed
        clc
        adc #$10
        cld
        sta intelligence
        ldx #$1A
        ldy #$09
        jsr position
        lda intelligence
        jsr print_number
        jmp finish_class

L6468:
        cmp #$B4
        beq L646F
        jmp choose_class

L646F:
        jsr print_form
        high_text "THIEF"
        .byte $00
        lda agility
        sed
        clc
        adc #$10
        cld
        sta agility
        ldx #$1A
        ldy #$05
        jsr position
        lda agility
        jsr print_number

; Convert the accepted class key to a zero-based index using the same borrow trick.
finish_class:
        clc
        lda class_index
        sbc #$B0
        sta class_index

clear_name:
        ldy #$0E
        ldx #$14
        jsr position
        jsr print_form
        .byte $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0  ; inline
        high_text "   "
        .byte $00
        ldx #$14
        ldy #$0E
        jsr position
        ldx #$0E
        lda #$00

L64BE:
        sta player,x
        dex
        bne L64BE
        ldx #$00

name_key:
        jsr read_key
        lda keyboard
        ora #$80
        cmp #$88
        beq clear_name
        cmp #$8D
        beq confirm
        jsr put_char
        sta player,x
        inx
        cpx #$0C
        bcc name_key

; N restarts the form. Y seeds position, region, HP, food and gold and writes all 256 bytes.
confirm:
        ldy #$10
        ldx #$1D
        jsr position
        jsr read_key
        jsr put_char
        cmp #$CE
        bne accept_answer
        jmp generation

accept_answer:
        cmp #$D9
        bne confirm
        lda #$14
        sta saved_x
        lda #$14
        sta saved_y
        lda #$02
        sta region
        lda #$04
        sta hp_hi
        sta food_hi
        sta gold_hi
        jsr write_file
        .word $4E00
        .word $0100
        .byte "PLAYER",0

request_master:
        jsr clear_window
        ldy #$0B
        ldx #$0B
        jsr position
        jsr print_form
        high_text "To play Ultima II"
        .byte $00
        ldy #$0D
        ldx #$09
        jsr position
        jsr print_form
.ifdef SINGLE_DISK
        high_text "press ESC for menu   "
.else
        high_text "insert Program Master"
.endif
        .byte $00
        bit strobe

L6563:
        jsr poll_key
        cmp #$9B
        bne L6563
return_to_menu:
        jsr set_prefix
.ifdef SINGLE_DISK
        .byte "/U2",0
        .res 5,$EA  ; preserve carry and all following addresses
.else
        .byte "/ULTIMA2",0
.endif
        bcs request_master
        jsr chain
        .byte "MI.HELLO",0

L6584:
        jmp L6584

print_form:
        pla
        sta $FE
        pla
        sta $FF
        ldy #$00

L658F:
        inc $FE
        bne L6595
        inc $FF

L6595:
        lda ($FE),y
        beq L65A1
        ora #$80
        jsr put_char
        jmp L658F

L65A1:
        lda $FF
        pha
        lda $FE
        pha
        rts

L65A8:
        cmp #$00
        beq L65B3
        bpl L65B1
        lda #$FF
        rts

L65B1:
        lda #$01

L65B3:
        rts

; Return two digits packed in A after Return. Backspace restarts the entry. Uses $FC.
read_bcd:
        jsr read_key
        cmp #$B0
        bcc read_bcd
        cmp #$BA
        bcs read_bcd
        jsr put_char
        sec
        sbc #$B0
        asl a
        asl a
        asl a
        asl a
        sta $FC

L65CB:
        jsr read_key
        cmp #$88
        bne L65D8
        jsr put_char
        jmp read_bcd

L65D8:
        cmp #$B0
        bcc L65CB
        cmp #$BA
        bcs L65CB
        jsr put_char
        sec
        sbc #$B0
        clc
        adc $FC
        sta $FC

L65EB:
        jsr read_key
        cmp #$88
        bne L65FB
        jsr put_char
        jsr put_char
        jmp read_bcd

L65FB:
        cmp #$8D
        bne L65EB
        lda $FC
        rts

; Reject <10 or over budget. Subtract A from $FA in decimal mode, restore binary mode before branching.
; On rejection discard the caller return and redraw the form.
spend_points:
        sta $FB
        cmp #$0A
        bcc L6629
        lda $FA
        sec
        sed
        sbc $FB
        cld
        bcc L6629
        jsr inverse_on
        sta $FA
        ldy #$02
        ldx #$21
        jsr position
        lda $FA
        jsr print_number
        jsr inverse_off
        jsr clear_to_edge
        rts

L6629:
        jsr print_form
        .byte $07,$07,$07,$00
        pla
        pla
        jmp generation

position:
        stx $24
        sty $25
        jsr $9703
        rts
