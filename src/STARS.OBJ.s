; STARS.OBJ | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
print_inline         = $4006
cursor_xy            = $4045
region               = $4E13
location             = $4E14
put_char             = $9712
set_prefix           = $B70F
keyboard             = $C000
speaker              = $C030
graphics             = $C050
hires                = $C057

delay                = $9709
print_number         = $970F
normalize_key        = $9736
clear_to_edge        = $9739
.org $8900

; Initialize coordinates from planet index $4E37. Consume one BCD fuel unit and check $4E2C.
space_view:
        jsr clear_view
        lda hires
        lda graphics
        lda #$80
        sta $1F80
        lda #$40
        sta $1F81
        ldx $4E37
        lda $8E38,x
        sta $1F89
        lda $8E42,x
        sta $1F8A
        lda $8E4C,x
        sta $1F8B
        sed
        lda $4EAF
        sec
        sbc #$01
        sta $4EAF
        cld
        lda #$27
        sta $21
        ldx #$1F
        ldy #$14
        jsr cursor_xy
        jsr print_inline
        high_text "Fuel="
        .byte $00
        ldx #$1F
        ldy #$15
        jsr cursor_xy
        jsr print_inline
        high_text "Xeno="
        .byte $00
        ldx #$1F
        ldy #$16
        jsr cursor_xy
        jsr print_inline
        high_text "Yako="
        .byte $00
        ldx #$1F
        ldy #$17
        jsr cursor_xy
        jsr print_inline
        high_text "Zabo="
        .byte $00
        lda #$1D
        sta $21
        jsr show_coordinates
        jsr L8C1A
        jsr L8C94
        lda $4E2C
        cmp #$05
        bcs space_prompt
        jsr print_inline
        .byte $8D
        high_text "YOU HAVE EXPLODED!"
        .byte $8D,$8D,$00

L89A4:
        jmp L89A4

space_prompt:
        jsr show_coordinates
        jsr print_inline
        high_text "Cmd: "
        .byte $00

L89B3:
        jsr animate_stars
        lda keyboard
        bpl L89B3
        jsr normalize_key
        cmp #$88
        bne L89C5
        jmp L89F8

L89C5:
        cmp #$95
        bne L89CC
        jmp L8A11

L89CC:
        cmp #$8D
        bne L89D3
        jmp L8A2B

L89D3:
        cmp #$AF
        bne L89DA
        jmp L8A45

L89DA:
        cmp #$C8
        bne L89E1
        jmp hyperwarp

L89E1:
        cmp #$CC
        bne L89E8
        jmp land

L89E8:
        jsr L8B9F
        lda #$80
        sta $1F80
        lda #$40
        sta $1F81
        jmp L89B3

L89F8:
        jsr print_inline
        high_text "Left"
        .byte $8D,$00
        jsr L8B9F
        lda #$20
        sta $1F80
        lda #$40
        sta $1F81
        jmp space_prompt

L8A11:
        jsr print_inline
        high_text "Right"
        .byte $8D,$00
        jsr L8B9F
        lda #$DF
        sta $1F80
        lda #$40
        sta $1F81
        jmp space_prompt

L8A2B:
        jsr print_inline
        high_text "Climb"
        .byte $8D,$00
        jsr L8B9F
        lda #$10
        sta $1F81
        lda #$80
        sta $1F80
        jmp space_prompt

L8A45:
        jsr print_inline
        high_text "Dive"
        .byte $8D,$00
        jsr L8B9F
        lda #$6F
        sta $1F81
        lda #$80
        sta $1F80
        jmp space_prompt

animate_stars:
        jsr L8C3A
        ldy #$00

; Y indexes a star. Quantize the absolute X displacement by 16 to select a step from $8B49.
advance_star:
        lda $1F00,y
        sta $1F82
        sec
        sbc $1F80
        bcs L8A88
        eor #$FF
        lsr a
        lsr a
        lsr a
        lsr a
        tax
        lda $1F82
        sec
        sbc $8B49,x
        bcs L8A82
        jmp L8B18

L8A82:
        sta $1F84
        jmp L8A9C

L8A88:
        lsr a
        lsr a
        lsr a
        lsr a
        tax
        lda $1F82
        clc
        adc $8B49,x
        sta $1F84
        bcc L8A9C
        jmp L8B18

L8A9C:
        lda $1F40,y
        sta $1F83
        sec
        sbc $1F81
        bcs L8ABE
        eor #$FF
        lsr a
        lsr a
        lsr a
        lsr a
        tax
        lda $1F83
        sec
        sbc $8B59,x
        sta $1F85
        bpl L8ACF
        jmp L8B18

L8ABE:
        lsr a
        lsr a
        lsr a
        lsr a
        tax
        lda $1F83
        clc
        adc $8B59,x
        bmi L8B18
        sta $1F85

L8ACF:
        sty $1F88
        lda $1F86
        beq L8AE4
        lda $1F82
        sta $B9
        lda $1F83
        sta $BA
        jsr L8B7F

L8AE4:
        ldy $1F88
        lda $1F84
        sta $B9
        sta $1F00,y
        lda $1F85
        sta $BA
        sta $1F40,y
        jsr L8B61
        ldy $1F88
        iny
        cpy #$40
        beq L8B0F
        lda $1F86
        cmp #$02
        bcs L8B0C
        bit speaker

L8B0C:
        jmp advance_star

L8B0F:
        lda $1F86
        beq L8B17
        jsr delay

L8B17:
        rts

L8B18:
        bit speaker
        lda $1F00,y
        sta $1F82
        lda $1F40,y
        sta $1F83
        jsr L8B3B
        sta $1F84
        jsr L8B3B
        and #$7F
        sta $1F85
        bit speaker
        jmp L8ACF

L8B3B:
        clc
        lda $DE
        adc #$09
        adc $DF
        ldx $DE
        sta $DE
        stx $DF
        rts

; step sizes indexed by distance
        .byte $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0C  ;   ............
        .byte $0D, $0E, $0F, $10, $01, $02, $03, $04, $05, $06, $07, $08  ;   ............

L8B61:
        lda $BA
        clc
        adc #$10
        tay
        lda $472C,y
        sta $FE
        lda $47EC,y
        sta $FF
        ldx $B9
        ldy $48B1,x
        iny
        lda $49D0,x
        ora ($FE),y
        sta ($FE),y
        rts

L8B7F:
        lda $BA
        clc
        adc #$10
        tay
        lda $472C,y
        sta $FE
        lda $47EC,y
        sta $FF
        ldx $B9
        ldy $48B1,x
        iny
        lda $49D0,x
        eor #$FF
        and ($FE),y
        sta ($FE),y
        rts

L8B9F:
        lda $1F80
        sta $B9
        lda $1F81
        sec
        sbc #$03
        sta $BA
        jsr L8B7F
        inc $BA
        jsr L8B7F
        inc $BA
        jsr L8B7F
        inc $BA
        jsr L8B7F
        inc $BA
        jsr L8B7F
        inc $BA
        jsr L8B7F
        inc $BA
        jsr L8B7F
        lda $1F80
        sec
        sbc #$03
        sta $B9
        lda $1F81
        sta $BA
        jsr L8B7F
        inc $B9
        jsr L8B7F
        inc $B9
        jsr L8B7F
        inc $B9
        inc $B9
        jsr L8B7F
        inc $B9
        jsr L8B7F
        inc $B9
        jsr L8B7F
        rts

clear_view:
        ldx #$01

L8BFB:
        lda $4733,x
        clc
        adc #$01
        sta $8C0F
        lda $47F3,x
        sta $8C10
        ldy #$25
        lda #$00

L8C0E:
        sta $FFFF,y
        dey
        bpl L8C0E
        inx
        cpx #$91
        bcc L8BFB
        rts

L8C1A:
        jsr L8C31
        ldy #$3F

L8C1F:
        jsr L8B3B
        sta $1F00,y
        jsr L8B3B
        and #$7F
        sta $1F40,y
        dey
        bpl L8C1F
        rts

L8C31:
        lda #$3B
        sta $DE
        lda #$67
        sta $DF
        rts

L8C3A:
        lda $1F80
        sta $B9
        lda $1F81
        sec
        sbc #$03
        sta $BA
        jsr L8B61
        inc $BA
        jsr L8B61
        inc $BA
        jsr L8B61
        inc $BA
        jsr L8B61
        inc $BA
        jsr L8B61
        inc $BA
        jsr L8B61
        inc $BA
        jsr L8B61
        lda $1F80
        sec
        sbc #$03
        sta $B9
        lda $1F81
        sta $BA
        jsr L8B61
        inc $B9
        jsr L8B61
        inc $B9
        jsr L8B61
        inc $B9
        inc $B9
        jsr L8B61
        inc $B9
        jsr L8B61
        inc $B9
        jsr L8B61
        rts

L8C94:
        jsr print_inline
        high_text "HYPERWARP ENGAGED!"
        .byte $8D,$00
        lda #$80
        sta $1F87
        lda #$00
        sta $1F86
        jsr L8C31

L8CB8:
        jsr animate_stars
        dec $1F87
        bne L8CB8
        lda #$80
        sta $1F87
        lda #$01
        sta $1F86
        jsr show_coordinates
        jsr L8C31

L8CD0:
        jsr animate_stars
        dec $1F87
        bne L8CD0
        inc $1F86

L8CDB:
        jsr animate_stars
        inc $1F86
        inc $1F86
        bpl L8CDB
        lda $4EAF
        lsr a
        bcc L8D1E
        lsr a
        bcc L8D1E
        sta $DF
        jsr print_inline
        high_text "Ship off course!"
        .byte $8D,$00
        jsr L8B3B
        and #$07
        sta $1F89
        jsr L8B3B
        and #$07
        sta $1F8A
        jsr L8B3B
        and #$07
        sta $1F8B

L8D1E:
        jsr identify_planet
        rts

; Consume another fuel unit, then read decimal coordinates into $1F89..8B.
hyperwarp:
        lda $4EAF
        bne L8D38
        jsr print_inline
        high_text "NO FUEL!"
        .byte $87,$8D,$00
        jmp space_prompt

L8D38:
        sed
        sec
        sbc #$01
        sta $4EAF
        cld
        jsr L8B9F
        lda #$80
        sta $1F80
        lda #$40
        sta $1F81
        jsr print_inline
        high_text "Hyperwarp to:"
        .byte $8D
        high_text "Xeno="
        .byte $00
        jsr digit
        sta $1F89
        jsr print_inline
        high_text " Yako="
        .byte $00
        jsr digit
        sta $1F8A
        jsr print_inline
        high_text " Zabo="
        .byte $00
        jsr digit
        sta $1F8B
        jsr print_inline
        .byte $8D
        high_text "PREPARE FOR HYPERWARP!"
        .byte $8D
        .byte $00
        jsr L8C31

L8DA9:
        jsr animate_stars
        dec $1F86
        lda $1F86
        cmp #$02
        bne L8DA9
        lda #$40
        sta $1F87
        jsr L8C31

L8DBE:
        jsr animate_stars
        dec $1F87
        bne L8DBE
        jsr L8C94
        jmp space_prompt

digit:
        jsr animate_stars
        lda keyboard
        bpl digit
        jsr normalize_key
        cmp #$B0
        bcc digit
        cmp #$BA
        bcs digit
        pha
        jsr put_char
        pla
        sec
        sbc #$B0
        rts

show_coordinates:
        lda #$27
        sta $21
        ldx #$24
        ldy #$14
        jsr cursor_xy
        lda $4EAF
        jsr print_number
        jsr clear_to_edge
        ldx #$24
        ldy #$15
        jsr cursor_xy
        lda $1F89
        jsr print_number
        jsr clear_to_edge
        ldx #$24
        ldy #$16
        jsr cursor_xy
        lda $1F8A
        jsr print_number
        jsr clear_to_edge
        ldx #$24
        ldy #$17
        jsr cursor_xy
        lda $1F8B
        jsr print_number
        jsr clear_to_edge
        lda #$1D
        sta $21
        ldx #$00
        ldy #$17
        jsr cursor_xy
        rts

; Xeno, Yako and Zabo, ten bytes per axis
        .byte $06, $05, $03, $06, $01, $02, $09, $04, $00, $09, $06, $04  ;   ............
        .byte $03, $02, $03, $08, $04, $00, $01, $09, $06, $05, $04, $03  ;   ............
        .byte $04, $05, $06, $05, $04, $09  ;   ......

; Check the sun first. Search the three coordinate arrays for a matching planet.
identify_planet:
        lda $1F89
        cmp #$04
        bne search_coordinates
        lda $1F8A
        cmp #$04
        bne search_coordinates
        lda $1F8B
        cmp #$04
        bne search_coordinates
        jsr print_inline
        .byte $8D,$8D
        high_text "YOU HIT THE SUN!"
        .byte $8D,$00
        jsr clear_view

L8E85:
        jmp L8E85

search_coordinates:
        ldx #$09

L8E8A:
        lda $8E38,x
        cmp $1F89
        bne L8EA2
        lda $8E42,x
        cmp $1F8A
        bne L8EA2
        lda $8E4C,x
        cmp $1F8B
        beq L8EC8

L8EA2:
        dex
        bpl L8E8A
        jsr print_inline
        high_text "You are in deep space."
        .byte $8D,$00
        lda #$0A
        sta $4E37
        jmp L8F9A

L8EC8:
        txa
        sta $4E37
        jsr print_inline
        high_text "You are orbiting "
        .byte $00
        lda $4E37
        cmp #$00
        beq L8F0B
        cmp #$01
        beq L8F19
        cmp #$02
        beq L8F29
        cmp #$03
        beq L8F37
        cmp #$04
        beq L8F44
        cmp #$05
        beq L8F54
        cmp #$06
        beq L8F63
        cmp #$07
        beq L8F72
        cmp #$08
        beq L8F82
        jmp L8F90

L8F0B:
        jsr print_inline
        high_text "Earth."
        .byte $8D,$00
        jmp L8F9A

L8F19:
        jsr print_inline
        high_text "Mercury."
        .byte $8D,$00
        jmp L8F9A

L8F29:
        jsr print_inline
        high_text "Venus."
        .byte $8D,$00
        jmp L8F9A

L8F37:
        jsr print_inline
        high_text "Mars."
        .byte $8D,$00
        jmp L8F9A

L8F44:
        jsr print_inline
        high_text "Jupiter."
        .byte $8D,$00
        jmp L8F9A

L8F54:
        jsr print_inline
        high_text "Saturn."
        .byte $8D,$00
        jmp L8F9A

L8F63:
        jsr print_inline
        high_text "Uranus."
        .byte $8D,$00
        jmp L8F9A

L8F72:
        jsr print_inline
        high_text "Neptune."
        .byte $8D,$00
        jmp L8F9A

L8F82:
        jsr print_inline
        high_text "Pluto."
        .byte $8D,$00
        jmp L8F9A

L8F90:
        jsr print_inline
        high_text "X."
        .byte $8D,$00
        jmp L8F9A

L8F9A:
        rts

; Home uses /PLAYER, other valid destinations require /GALACTIC. ESC retries a failed prefix.
land:
        jsr L8B9F
        lda #$80
        sta $1F80
        lda #$40
        sta $1F81
        jsr print_inline
        high_text "Landing requested!"
        .byte $8D,$00
        jsr identify_planet
        lda $4E37
        cmp #$0A
        bne L8FE0
        jsr print_inline
        high_text "REQUEST DENIED!"
        .byte $8D,$00
        jmp space_prompt

L8FE0:
        cmp #$00
        bne use_galactic
        beq use_player

request_player:
        jsr print_inline
        high_text "(Insert Player Disk)"
        .byte $8D,$00

L8FFF:
        jsr animate_stars
        lda keyboard
        bpl L8FFF
        jsr normalize_key
        cmp #$9B
        bne L8FFF

use_player:
        jsr set_prefix
.ifdef SINGLE_DISK
        .byte "/U2/PLY",0
.else
        .byte "/PLAYER",0
.endif
        bcs request_player
        lda #$00
        sta location
        lda #$04
        sta region
        rts

request_galactic:
        jsr print_inline
        high_text "(Insert Galactic Disk)"
        .byte $8D,$00

L9041:
        jsr animate_stars
        lda keyboard
        bpl L9041
        jsr normalize_key
        cmp #$9B
        bne L9041

use_galactic:
        jsr set_prefix
.ifdef SINGLE_DISK
        .byte "/U2/SPACE",0
.else
        .byte "/GALACTIC",0
.endif
        bcs request_galactic
        lda #$00
        sta location
        lda $4E37
        sta region
        rts
