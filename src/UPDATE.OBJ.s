; UPDATE.OBJ | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
world_x              = $0000
world_y              = $0001
tile_n               = $0013
tile_s               = $0014
tile_e               = $0015
tile_w               = $0016

.org $A900

; Read 20 by 10 map cells around $00/$01. Negative $10 selects wraparound.
; Use $4B00 as scratch, bit 7 to skip unchanged cells, $4C00 as the previous frame.
update_view:
        lda $10
        cmp #$FF
        bne LA909
        jmp LA997

LA909:
        sec
        lda world_y
        sbc #$05
        sta $03
        sec
        lda world_x
        sbc #$09
        sta $02
        lda #$00
        sta $05
        sta $04
        tay
        tax

LA91F:
        clc
        lda $04
        adc $02
        cmp #$40
        bcs LA930
        lda $05
        adc $03
        cmp #$40
        bcc LA935

LA930:
        lda $10
        jmp LA951

LA935:
        sta $07
        lda #$00
        lsr $07
        ror a
        lsr $07
        ror a
        adc $04
        adc $02
        sta $06
        clc
        lda $07
        adc #$10
        sta $07
        lda ($06),y
        lsr a
        and #$FE

LA951:
        cmp $4C00,x
        bne LA960
        cmp #$00
        beq LA960
        cmp #$2E
        beq LA960
        ora #$80

LA960:
        sta $4B00,x
        inx
        inc $04
        lda $04
        cmp #$14
        bne LA91F
        sty $04
        inc $05
        lda $05
        cmp #$0A
        bne LA91F
        lda $4B6D
        sta $12
        lda $4B59
        sta tile_n
        lda $4B81
        sta tile_s
        lda $4B6C
        sta tile_w
        lda $4B6E
        sta tile_e
        lda $11
        sta $4B6D
        jmp LAA1E

LA997:
        sec
        lda world_y
        sbc #$05
        and #$3F
        sta $03
        sec
        lda world_x
        sbc #$09
        and #$3F
        sta $02
        lda #$00
        sta $05
        sta $04
        tay
        tax

LA9B1:
        clc
        lda $04
        adc $02
        and #$3F
        sta $17
        clc
        lda $05
        adc $03
        and #$3F
        sta $07
        lda #$00
        lsr $07
        ror a
        lsr $07
        ror a
        adc $17
        sta $06
        clc
        lda $07
        adc #$10
        sta $07
        lda ($06),y
        lsr a
        and #$FE
        cmp $4C00,x
        bne LA9EA
        cmp #$00
        beq LA9EA
        cmp #$2E
        beq LA9EA
        ora #$80

LA9EA:
        sta $4B00,x
        inx
        inc $04
        lda $04
        cmp #$14
        bne LA9B1
        sty $04
        inc $05
        lda $05
        cmp #$0A
        bne LA9B1

; Cache center and four adjacent tile codes before drawing the player over the center.
cache_neighbors:
        lda $4B6D
        sta $12
        lda $4B59
        sta tile_n
        lda $4B81
        sta tile_s
        lda $4B6C
        sta tile_w
        lda $4B6E
        sta tile_e
        lda $11
        sta $4B6D

LAA1E:
        ldx #$08
        stx $0C
        ldx #$00

; Patch destination addresses using scanline $0C. Source page is $08 plus half the low row nibble.
; LSR saves odd/even in C. ROR selects $00 or $80 for the horizontal pair of byte planes.
draw_row:
        ldy $0C
        lda $472C,y
        sta $AA63
        sta $AA73
        lda $47EC,y
        sta $AA64
        sta $AA74
        tya
        and #$0F
        lsr a
        ora #$08
        sta $AA5F
        sta $AA6E
        lda #$00
        sta $0D
        ror a
        sta $AA5E
        adc #$01
        sta $AA6D
        lda $4B00,x
        bmi LAA75
        bcc LAA69

LAA58:
        ldy $4B00,x
        bmi LAA75
        lda $FFFF,y
        ldy $0D
        sta $FFFF,y
        cpy #$26
        beq LAA75

LAA69:
        ldy $4B00,x
        lda $FFFF,y
        ldy $0D
        iny
        sta $FFFF,y

LAA75:
        inx
        lda $0D
        adc #$02
        sta $0D
        cmp #$28
        bcc LAA58
        inc $0C
        lda $0C
        cmp #$98
        beq LAA93
        and #$0F
        beq draw_row
        txa
        sbc #$13
        tax
        jmp draw_row

LAA93:
        ldx #$00

LAA95:
        lda $4B00,x
        and #$7F
        sta $4C00,x
        inx
        cpx #$F0
        bne LAA95
        rts
