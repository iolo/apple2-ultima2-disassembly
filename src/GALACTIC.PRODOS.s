; /GALACTIC/PRODOS | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
cout                 = $FDED

.org $2000

; GALACTIC system file. Save boot slot X and copy file +$200..11FF from $2200 to banked $D000.
install_services:
        stx $50
        stx $7F
        lda #$59
        sta $03F2
        lda #$FF
        sta $03F3
        eor #$A5
        sta $03F4
        lda #$01
        sta $78
        ldy #$00
        sty $6C
        sty $6D
        sty $6E
        lda $C081
        jsr $FE93
        jsr $FE89
        lda #$95
        jsr cout
        ldx #$FF
        txs
        lda $C08B
        lda $C08B
        lda #$00
        sta $00
        sta $02
        lda #$22
        sta $01
        lda #$D0
        sta $03
        ldy #$00

L2046:
        lda ($00),y
        sta ($02),y
        iny
        bne L2046
        inc $01
        inc $03
        lda $03
        cmp #$E0
        bne L2046
        beq read_volume

reboot_slot:
        ldx $50
        ldy #$00
        sty $00
        lda #$21
        sta $01

L2063:
        lda #$00

L2065:
        sta ($00),y
        iny
        bne L2065
        inc $01
        lda $01
        cmp #$C0
        bne L2063
        txa
        lsr a
        lsr a
        lsr a
        lsr a
        adc #$C0
        sta $2081
        sta $C081
        jmp $C600

; Read root directory block 2 into $D600. Cache the high-bit volume name and probe slots.
read_volume:
        lda $50
        sta $D5F9
        lda #$02
        sta $70
        lda #$00
        sta $71
        jsr read_block
        bcs reboot_slot
        lda #$00
        sta $75
        lda #$D6
        sta $76
        ldy #$04
        lda ($75),y
        and #$0F
        tay
        clc
        lda $75
        adc #$05
        sta $75
        lda $76
        adc #$00
        sta $76

L20B0:
        lda ($75),y
        ora #$80
        sta $D5CA,y
        dey
        bpl L20B0
        jsr L2151
        ldy #$07

L20BF:
        tya
        asl a
        asl a
        asl a
        asl a
        and #$F0
        tax
        stx $7F
        lda #$01
        sta $78
        jsr probe_drive
        bcs L20D6
        txa
        sta $D5DA,y

L20D6:
        lda #$02
        sta $78
        jsr probe_drive
        bcs L20EA
        txa
        sta $D5E2,y
        sty $51
        jsr L2151
        ldy $51

L20EA:
        dey
        bne L20BF
        lda $50
        sta $7F
        lda #$01
        sta $78
        jsr start_program
        jmp reboot_slot

probe_drive:
        sty $51
        ldy #$07
        lda #$00
        sta $75
        lda #$C0
        sta $76
        clc
        lda $51
        adc $76
        sta $76

L210E:
        lda ($75),y
        cmp $2192,y
        bne L2146
        pha
        pla
        pha
        pla
        dey
        dey
        bpl L210E
        ldy #$FF
        lda ($75),y
        cmp #$00
        bne L2146
        jsr LD3DE
        lda $C08E,x
        ldy #$02
        jsr L2153
        lda $C08C,x
        lda #$FF
        sta $55

L2137:
        jsr L2168
        cmp $C08C,x
        bne L214A
        jsr L216B
        dec $55
        bne L2137

L2146:
        sec
        ldy $51
        rts

L214A:
        jsr L216C
        clc
        ldy $51
        rts

L2151:
        ldy #$09

L2153:
        lda #$FF
        jsr L215C
        dey
        bne L2153
        rts

L215C:
        sec

L215D:
        pha

L215E:
        sbc #$01
        bne L215E
        pla
        sbc #$01
        bne L215D
        rts

L2168:
        jsr L216B

L216B:
        rts

L216C:
        ldx $7F
        lda $C08E,x
        lda $C088,x
        lda #$00
        sta $55

L2178:
        lda $C08C,x
        nop
        jsr L2168
        cmp $C08C,x
        bne L2178
        dec $55
        bne L2178
        rts

; File +$0189, 119 unclassified bytes
        .byte $AD, $8B, $C0, $AD, $8B, $C0, $4C, $A8, $DF, $A2, $20, $A0  ; ? -.@-.@L(_"  
        .byte $00, $64, $03, $64, $3C, $39, $33, $2C, $32, $30, $38, $3A  ; ? .d.d<93,208:
        .byte $B9, $37, $39, $34, $2C, $32, $30, $35, $3A, $00, $FB, $09  ; ? 9794,205:.{.
        .byte $69, $00, $B9, $37, $39, $35, $2C, $30, $3A, $B9, $37, $39  ; ? i.9795,0:979
        .byte $36, $2C, $32, $30, $38, $3A, $B9, $37, $39, $37, $2C, $32  ; ? 6,208:9797,2
        .byte $30, $38, $3A, $B9, $37, $39, $38, $2C, $31, $39, $3A, $B9  ; ? 08:9798,19:9
        .byte $37, $39, $39, $2C, $37, $34, $3A, $B9, $38, $30, $30, $2C  ; ? 799,74:9800,
        .byte $31, $34, $31, $3A, $B9, $38, $30, $31, $2C, $30, $3A, $B9  ; ? 141:9801,0:9
        .byte $38, $30, $32, $2C, $32, $30, $38, $3A, $B9, $38, $30, $33  ; ? 802,208:9803
        .byte $2C, $32, $30, $35, $A0, $A0, $4E, $0A, $6E, $00, $B9  ; ? ,205  N.n.9

.org $D000

LD000:
        jmp LD02A

LD003:
        jmp LD039

LD006:
        jmp LD04B

LD009:
        jmp LD05A

LD00C:
        jmp LD06C

LD00F:
        jmp LD07B

LD012:
        jmp LD08D

LD015:
        jmp LD09C

LD018:
        jmp LD0AE

LD01B:
        jmp LD0C0

LD01E:
        jmp LD0D5

LD021:
        jmp LD118

LD024:
        jmp LD14F

LD027:
        jmp write_block

LD02A:
        jsr LD591
        jsr LD4AB
        jsr LD4EE
        jsr LD564
        jmp LD17F

LD039:
        jsr LD591
        jsr LD4AB
        jsr LD547
        jsr LD4F6
        jsr LD564
        jmp LD17F

LD04B:
        jsr LD4AB
        jsr LD4EE
        jsr LD522
        jsr LD564
        jmp LD17F

LD05A:
        jsr LD4AB
        jsr LD547
        jsr LD522
        jsr LD4F6
        jsr LD564
        jmp LD17F

LD06C:
        jsr LD591
        jsr LD4AB
        jsr LD4EE
        jsr LD564
        jmp start_program

LD07B:
        jsr LD591
        jsr LD4AB
        jsr LD547
        jsr LD4F6
        jsr LD564
        jmp start_program

LD08D:
        jsr LD4AB
        jsr LD4EE
        jsr LD522
        jsr LD564
        jmp start_program

LD09C:
        jsr LD4AB
        jsr LD547
        jsr LD522
        jsr LD4F6
        jsr LD564
        jmp start_program

LD0AE:
        jsr LD4AB
        jsr LD4EE
        jsr LD522
        jsr LD4EA
        jsr LD564
        jmp LD190

LD0C0:
        jsr LD4AB
        jsr LD547
        jsr LD522
        jsr LD4EA
        jsr LD4F6
        jsr LD564
        jmp LD190

LD0D5:
        jsr LD4AB
        lda #$CA
        sta $54
        lda #$D5
        sta $55
        lda $68
        sta $6A
        lda $69
        sta $6B
        jsr LD4D2
        bcc LD102

LD0ED:
        lda ($6A),y
        beq LD0F9
        inc $6A
        bne LD0ED
        inc $6B
        bne LD0ED

LD0F9:
        lda $6B
        pha
        lda $6A
        pha
        lda #$10
        rts

LD102:
        clc
        lda $68
        adc #$01
        sta $68
        lda $69
        adc #$00
        sta $69
        jsr LD4FE
        jsr LD564
        jmp LD143

LD118:
        jsr LD4AB
        jsr LD547
        lda #$CA
        sta $54
        lda #$D5
        sta $55
        jsr LD4D2
        bcc LD13D
        clc
        lda $6A
        adc #$02
        sta $6A
        lda $6B
        adc #$00
        sta $6B
        lda #$10
        jmp ($006A)

LD13D:
        jsr LD4FE
        jsr LD564

LD143:
        jsr match_volume
        bcs LD14C
        lda #$00
        clc
        rts

LD14C:
        jmp search_drives

LD14F:
        jsr LD4AB
        jsr LD52E
        jsr LD564

read_block:
        lda #$00
        sta $75
        lda #$D6
        sta $76
        lda #$01
        sta $77
        jmp transfer_block

write_block:
        jsr LD4AB
        jsr LD52E
        jsr LD564
        lda #$00
        sta $75
        lda #$D6
        sta $76
        lda #$02
        sta $77
        jmp transfer_block

LD17F:
        lda #$01
        sta $7E
        jsr load_program
        rts

; Load the file named at $D5B9. On success jump via its auxiliary address at $62/63.
start_program:
        jsr LD17F
        bcc LD18D
        rts

LD18D:
        jmp ($0062)

LD190:
        lda #$02
        sta $7E
        jsr load_program
        rts

load_program:
        jsr match_volume
        bcc LD1A6
        jsr search_drives
        bcc LD1A6

LD1A2:
        lda #$06
        sec

LD1A5:
        rts

LD1A6:
        jsr find_file
        bcs LD1A2
        ldy #$10
        lda ($75),y
        cmp #$06
        beq LD1B6
        lda #$0D
        rts

LD1B6:
        ldy #$00
        lda ($75),y
        and #$F0
        sta $7C
        ldy #$11
        lda ($75),y
        sta $66
        iny
        lda ($75),y
        sta $67
        iny
        lda ($75),y
        sta $60
        iny
        lda ($75),y
        sta $61
        sec
        lda $60
        sbc #$01
        sta $60
        lda $61
        sbc #$01
        sta $61
        iny
        lda ($75),y
        sta $64
        iny
        lda ($75),y
        sta $65
        ldy #$1F
        lda ($75),y
        sta $62
        iny
        lda ($75),y
        sta $63
        lda $66
        sta $70
        lda $67
        sta $71
        lda #$00
        sta $75
        lda #$D6
        sta $76
        lda #$00
        sta $68
        lda #$D6
        sta $69
        lda #$00
        sta $6A
        lda #$D7
        sta $6B
        jsr transfer_block
        bcs LD1A5
        lda $6C
        ora $6D
        beq LD228
        lda $6C
        sta $62
        lda $6D
        sta $63

LD228:
        lda $7C
        cmp #$10
        bne LD242
        lda $7E
        cmp #$02
        beq LD23F
        lda $62
        sta $68
        lda $63
        sta $69
        jmp LD29E

LD23F:
        jmp LD2DE

LD242:
        ldy #$00
        sty $7D
        lda $7E
        sta $77
        lda $62
        sta $75
        lda $63
        sta $76

LD252:
        ldy $7D
        lda ($68),y
        sta $70
        lda ($6A),y
        sta $71
        inc $7D
        jsr transfer_block
        bcs LD2DD
        clc
        lda $76
        adc #$02
        sta $76
        sec
        lda $65
        sbc #$02
        sta $65
        dec $60
        lda $60
        cmp #$01
        bne LD252
        lda $77
        cmp #$02
        beq LD2CB
        ldy $7D
        lda ($68),y
        sta $70
        lda ($6A),y
        sta $71
        lda $75
        sta $68
        lda $76
        sta $69
        lda #$00
        sta $75
        lda #$D6
        sta $76
        jsr transfer_block
        bcs LD2DD

LD29E:
        lda $65
        beq LD2B7
        ldy #$00

LD2A4:
        lda ($75),y
        sta ($68),y
        iny
        bne LD2A4
        inc $76
        inc $69
        dec $65
        beq LD2B7
        ldy #$00
        beq LD2BC

LD2B7:
        ldy $64
        beq LD2C7
        dey

LD2BC:
        lda ($75),y
        sta ($68),y
        dey
        bne LD2BC
        lda ($75),y
        sta ($68),y

LD2C7:
        lda #$00
        clc
        rts

LD2CB:
        ldy $7D
        lda ($68),y
        sta $70
        lda ($6A),y
        sta $71
        jsr transfer_block
        bcs LD2DD
        lda #$00
        clc

LD2DD:
        rts

LD2DE:
        lda $7E
        sta $77
        lda $62
        sta $75
        lda $63
        sta $76
        jmp transfer_block

find_file:
        lda #$01
        sta $77
        lda #$02
        sta $70
        lda #$00
        sta $71
        lda #$2B
        sta $7B

LD2FD:
        lda #$00
        sta $75
        lda #$D6
        sta $76
        jsr transfer_block
        bcc LD30B
        rts

LD30B:
        lda #$00
        sta $75
        lda #$D6
        sta $76
        clc
        lda $75
        adc $7B
        sta $75
        lda $76
        adc #$00
        sta $76

LD320:
        ldy #$00
        lda ($75),y
        beq LD33C
        and #$0F
        tay
        cmp $D5B9
        bne LD33C

LD32E:
        lda $D5B9,y
        and #$7F
        cmp ($75),y
        bne LD33C
        dey
        bne LD32E
        clc
        rts

LD33C:
        clc
        lda $75
        adc #$27
        sta $75
        lda $76
        adc #$00
        sta $76
        lda $76
        cmp #$D8
        bcc LD320
        lda $75
        cmp #$00
        bcc LD320
        lda #$04
        sta $7B
        inc $70
        lda $70
        cmp #$06
        bcc LD2FD
        sec
        rts

; Convert block $70/71 to track and two sector numbers using $D5A9/B1.
; $75/76 is the transfer address. Increment the page for the second sector.
transfer_block:
        lda #$00
        sta $72
        lda $71
        sta $7A
        lda $70
        sta $79
        and #$07
        tay
        clc
        ror $7A
        ror $79
        ror $7A
        ror $79
        ror $7A
        ror $79
        lda $79
        sta $72
        lda $D5A9,y
        sta $73
        lda $D5B1,y
        sta $74
        jsr sector_io
        bcs LD39D
        lda $74
        sta $73
        inc $76
        jsr sector_io
        dec $76

LD39D:
        rts

sector_io:
        lda #$00
        sta $D5ED
        lda $7F
        sta $D5EB
        lda $78
        sta $D5EC
        lda $72
        sta $D5EE
        lda $73
        sta $D5EF
        lda $77
        sta $D5F6
        lda $75
        sta $D5F2
        lda $76
        sta $D5F3
        jsr invoke_rwts
        bcc LD3DA
        lda $D5F7
        cmp #$10
        bne LD3D6
        lda #$04
        sec
        rts

LD3D6:
        lda #$08
        sec
        rts

LD3DA:
        clc
        lda #$00
        rts

LD3DE:
        ldx $7F
        lda $78
        cmp #$01
        bne LD3EC
        lda $C08A,x
        jmp LD3EF

LD3EC:
        lda $C08B,x

LD3EF:
        lda $C089,x
        rts

LD3F3:
        ldx $7F
        lda $C088,x
        rts

LD3F9:
        jsr LD3DE
        lda $C08E,x
        lda #$00
        sta $79
        lda #$80
        sta $7A

LD407:
        lda $C08C,x
        bpl LD407
        inc $79
        bne LD414
        inc $7A
        beq LD423

LD414:
        cmp #$D5
        bne LD407

LD418:
        lda $C08C,x
        bpl LD418
        cmp #$AA
        bne LD407
        clc
        rts

LD423:
        sec
        rts

search_drives:
        ldy #$01
        lda $7F
        pha
        lda $78
        pha

LD42D:
        sty $51
        lda $D5DA,y
        beq LD43F
        sta $7F
        lda #$01
        sta $78
        jsr match_volume
        bcc LD45E

LD43F:
        lda #$02
        sta $78
        ldy $51
        lda $D5E2,y
        beq LD44F
        jsr match_volume
        bcc LD45E

LD44F:
        ldy $51
        iny
        cpy #$08
        bne LD42D
        pla
        sta $78
        pla
        sta $7F
        sec
        rts

LD45E:
        pla
        pla
        clc
        rts

; File +$0662, 1 unclassified bytes
        .byte $60  ; ? `

match_volume:
        jsr LD3F9
        bcs LD4A6
        lda #$00
        sta $75
        lda #$D6
        sta $76
        lda #$02
        sta $70
        lda #$00
        sta $71
        lda #$01
        sta $77
        jsr transfer_block
        ldy #$04
        lda ($75),y
        and #$0F
        tay
        dey
        clc
        lda $75
        adc #$05
        sta $75
        lda $76
        adc #$00
        sta $76

LD494:
        lda ($75),y
        ora #$80
        cmp #$AF
        beq LD4A1
        cmp $D5CA,y
        bne LD4A6

LD4A1:
        dey
        bpl LD494
        clc
        rts

LD4A6:
        jsr LD3F3
        sec
        rts

LD4AB:
        lda #$00
        sta $6E
        cld
        pla
        sta $52
        pla
        sta $53
        pla
        sta $68
        pla
        sta $69
        clc
        lda $68
        adc #$01
        sta $68
        lda $69
        adc #$00
        sta $69
        ldy #$00
        lda $53
        pha
        lda $52
        pha
        rts

LD4D2:
        lda ($6A),y
        ora #$80
        cmp #$AF
        bne LD4E8
        clc
        lda $6A
        adc #$01
        sta $6A
        lda $6B
        adc #$00
        sta $6B
        rts

LD4E8:
        sec
        rts

LD4EA:
        iny
        jmp LD512

LD4EE:
        lda $68
        sta $6A
        lda $69
        sta $6B

LD4F6:
        lda #$BA
        sta $54
        lda #$D5
        sta $55

LD4FE:
        lda ($6A),y
        beq LD509
        ora #$80
        sta ($54),y
        iny
        bne LD4FE

LD509:
        sta ($54),y
        sty $D5B9
        lda $6E
        bne LD51F

LD512:
        iny
        tya
        clc
        adc $68
        sta $68
        lda $69
        adc #$00
        sta $69

LD51F:
        ldy #$00
        rts

LD522:
        lda ($68),y
        sta $6C
        iny
        lda ($68),y
        sta $6D
        jmp LD512

LD52E:
        ldy #$00
        lda ($68),y
        sta $6A
        iny
        lda ($68),y
        sta $6B
        ldy #$00
        lda ($6A),y
        sta $70
        iny
        lda ($6A),y
        sta $71
        jmp LD512

LD547:
        lda #$FF
        sta $6E
        lda ($68),y
        sta $6A
        iny
        lda ($68),y
        sta $6B
        iny
        tya
        clc
        adc $68
        sta $68
        lda $69
        adc #$00
        sta $69
        ldy #$00
        rts

LD564:
        lda #$00
        sta $6E
        pla
        sta $52
        pla
        sta $53
        clc
        lda $52
        adc #$01
        sta $52
        lda $53
        adc #$00
        sta $53
        sec
        lda $68
        sbc #$01
        sta $68
        lda $69
        sbc #$00
        sta $69
        lda $69
        pha
        lda $68
        pha
        jmp ($0052)

LD591:
        lda #$00
        sta $6C
        sta $6D
        rts

; Pass the I/O block at $D5EA in A/Y. Preserve interrupt status, return carry on failure.
invoke_rwts:
        ldy #$EA
        lda #$D5
        php
        sei
        jsr rwts
        bcs LD5A6
        plp
        clc
        rts

LD5A6:
        plp
        sec
        rts

; block sector tables, startup path, volumes, drives and RWTS parameters
        .byte $00,$04,$08,$0C,$01,$05,$09,$0D,$02,$06,$0A,$0E
        .byte $03,$07,$0B,$0F,$07,$D3,$D4,$C1,$D2,$D4,$D5,$D0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$C2,$D2,$C9
        .byte $D4,$C9,$D3,$C8,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$01,$60,$01,$00,$00,$08,$FA
        .byte $D5,$00,$D6,$00,$00,$01,$00,$00,$60,$00,$01,$EF
        .byte $D8,$AD,$A0
; File +$0800, 512 unclassified bytes
        .byte $A0,$A0,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$00 ; ?
        .byte $20,$63,$12,$20,$2E,$11,$20,$59,$11,$20,$AB,$11 ; ?
        .byte $A9,$08,$85,$24,$20,$E2,$12,$20,$48,$10,$A2,$08 ; ?
        .byte $DD,$56,$10,$F0,$05,$CA,$10,$F8,$30,$EA,$8A,$0A ; ?
        .byte $AA,$BD,$6B,$10,$85,$50,$E8,$BD,$6B,$10,$85,$51 ; ?
        .byte $20,$B2,$12,$20,$45,$10,$4C,$18,$10,$6C,$50,$00 ; ?
        .byte $2C,$10,$C0,$AD,$00,$C0,$10,$FB,$2C,$10,$C0,$60 ; ?
        .byte $FF,$F4,$D8,$C2,$C5,$D0,$CE,$CC,$C3,$95,$88,$D8 ; ?
        .byte $C2,$C5,$D0,$CE,$CC,$C3,$A0,$A0,$A0,$FF,$F2,$7F ; ?
        .byte $10,$A2,$10,$AC,$10,$B6,$10,$D1,$10,$D5,$10,$09 ; ?
        .byte $13,$0A,$11,$16,$11,$FF,$F1,$20,$58,$FC,$20,$F1 ; ?
        .byte $12,$20,$82,$13,$AD,$28,$81,$F0,$06,$20,$7B,$12 ; ?
        .byte $4C,$96,$10,$20,$A3,$13,$20,$3F,$FF,$AD,$B2,$13 ; ?
        .byte $48,$AD,$B1,$13,$48,$60,$20,$2E,$11,$20,$59,$11 ; ?
        .byte $20,$AB,$11,$60,$20,$50,$11,$20,$59,$11,$20,$AB ; ?
        .byte $11,$60,$A9,$80,$8D,$B0,$13,$20,$9C,$11,$20,$9C ; ?
        .byte $11,$20,$7D,$11,$B0,$04,$20,$AB,$11,$60,$20,$AB ; ?
        .byte $11,$20,$31,$12,$60,$20,$AB,$11,$60,$20,$37,$11 ; ?
        .byte $A5,$51,$C9,$7F,$D0,$0A,$A5,$50,$C9,$80,$90,$04 ; ?
        .byte $20,$4A,$12,$60,$A0,$00,$B1,$50,$CD,$20,$81,$F0 ; ?
        .byte $0C,$E6,$50,$D0,$F5,$E6,$51,$10,$F1,$20,$FB,$11 ; ?
        .byte $60,$20,$45,$11,$20,$A0,$A0,$20,$AB,$11,$20,$D6 ; ?
        .byte $11,$60,$A9,$78,$8D,$B0,$13,$20,$9C,$11,$20,$AB ; ?
        .byte $11,$60,$A9,$88,$8D,$B0,$13,$20,$9C,$11,$20,$7D ; ?
        .byte $11,$B0,$04,$20,$AB,$11,$60,$20,$AB,$11,$20,$31 ; ?
        .byte $12,$60,$A9,$00,$85,$3C,$A9,$65,$85,$3D,$60,$A5 ; ?
        .byte $3C,$38,$E9,$78,$85,$50,$A5,$3D,$E9,$00,$85,$51 ; ?
        .byte $60,$A5,$51,$85,$3D,$A5,$50,$29,$F8,$85,$3C,$60 ; ?
        .byte $A9,$80,$85,$3C,$A9,$7F,$85,$3D,$60,$A5,$3C,$18 ; ?
        .byte $69,$7F,$85,$3E,$A5,$3D,$69,$00,$85,$3F,$C9,$80 ; ?
        .byte $D0,$11,$A9,$7F,$85,$3F,$85,$3D,$A9,$FF,$85,$3E ; ?
        .byte $A9,$80,$85,$3C,$38,$B0,$10,$18,$60,$A5,$3D,$C9 ; ?
        .byte $64,$D0,$F8,$A9,$65,$85,$3D,$A9,$00,$85,$3C,$38 ; ?
        .byte $60,$A5,$3C,$18,$6D,$B0,$13,$85,$3C,$A5,$3D,$69 ; ?
        .byte $00,$85,$3D,$60,$A5,$3C,$38,$ED,$B0,$13,$85,$3C ; ?
        .byte $A5,$3D,$E9,$00,$85,$3D,$60,$20,$C7,$11,$A9,$05 ; ?
        .byte $20,$5B,$FB,$A9,$00,$85,$24,$20,$59,$11,$B0,$04 ; ?
        .byte $20,$B3,$FD,$60,$20,$B3,$FD,$20,$4A,$12,$60,$A9 ; ?
        .byte $06,$20,$5B,$FB,$A9,$1D,$85,$24,$A9,$A0,$20,$F0 ; ?
        .byte $FD,$60,$A9,$06,$20,$5B,$FB,$A5,$50,$29,$07,$8D ; ?
        .byte $B4,$13,$0A,$18,$6D,$B4,$13,$18,$69,$05,$85,$24 ; ?
        .byte $A9,$A8,$20,$F0,$FD,$E6,$24,$E6,$24,$A9,$A9,$20 ; ?
        .byte $F0,$FD,$60,$20,$8D,$13,$DA,$7F ; ?

LD800:
        ldx #$00
        ldy #$02

LD804:
        dey
        lda ($3E),y
        lsr a
        rol $DC00,x
        lsr a
        rol $DC00,x
        sta $DB00,y
        inx
        cpx #$56
        bcc LD804
        ldx #$00
        tya
        bne LD804
        ldx #$55

LD81E:
        lda $DC00,x
        and #$3F
        sta $DC00,x
        dex
        bpl LD81E
        rts

LD82A:
        sec
        stx $57
        stx $0678
        lda $C08D,x
        lda $C08E,x
        bmi LD8B4
        lda $DC00
        sta $56
        lda #$FF
        sta $C08F,x
        ora $C08C,x
        pha
        pla
        nop
        ldy #$04

LD84A:
        pha
        pla
        jsr LD8B9
        dey
        bne LD84A
        lda #$D5
        jsr LD8B8
        lda #$AA
        jsr LD8B8
        lda #$AD
        jsr LD8B8
        tya
        ldy #$56
        bne LD869

LD866:
        lda $DC00,y

LD869:
        eor $DBFF,y
        tax
        lda $DA29,x
        ldx $57
        sta $C08D,x
        lda $C08C,x
        dey
        bne LD866
        lda $56
        nop

LD87E:
        eor $DB00,y
        tax
        lda $DA29,x
        ldx $0678
        sta $C08D,x
        lda $C08C,x
        lda $DB00,y
        iny
        bne LD87E
        tax
        lda $DA29,x
        ldx $57
        jsr LD8BB
        lda #$DE
        jsr LD8B8
        lda #$AA
        jsr LD8B8
        lda #$EB
        jsr LD8B8
        lda #$FF
        jsr LD8B8
        lda $C08E,x

LD8B4:
        lda $C08C,x
        rts

LD8B8:
        clc

LD8B9:
        pha
        pla

LD8BB:
        sta $C08D,x
        ora $C08C,x
        rts

LD8C2:
        ldy #$00

LD8C4:
        ldx #$56

LD8C6:
        dex
        bmi LD8C4
        lda $DB00,y
        lsr $DC00,x
        rol a
        lsr $DC00,x
        rol a
        sta ($3E),y
        iny
        cpy $56
        bne LD8C6
        rts

LD8DC:
        ldy #$20

LD8DE:
        dey
        beq LD942

LD8E1:
        lda $C08C,x
        bpl LD8E1

LD8E6:
        eor #$D5
        bne LD8DE
        nop

LD8EB:
        lda $C08C,x
        bpl LD8EB
        cmp #$AA
        bne LD8E6
        ldy #$56

LD8F6:
        lda $C08C,x
        bpl LD8F6
        cmp #$AD
        bne LD8E6
        lda #$00

LD901:
        dey
        sty $56

LD904:
        ldy $C08C,x
        bpl LD904
        eor LDA00,y
        ldy $56
        sta $DC00,y
        bne LD901

LD913:
        sty $56

LD915:
        ldy $C08C,x
        bpl LD915
        eor LDA00,y
        ldy $56
        sta $DB00,y
        iny
        bne LD913

LD925:
        ldy $C08C,x
        bpl LD925
        cmp LDA00,y
        bne LD942

LD92F:
        lda $C08C,x
        bpl LD92F
        cmp #$DE
        bne LD942
        nop

LD939:
        lda $C08C,x
        bpl LD939
        cmp #$AA
        beq LD99E

LD942:
        sec
        rts

LD944:
        ldy #$FC
        sty $56

LD948:
        iny
        bne LD94F
        inc $56
        beq LD942

LD94F:
        lda $C08C,x
        bpl LD94F

LD954:
        cmp #$D5
        bne LD948
        nop

LD959:
        lda $C08C,x
        bpl LD959
        cmp #$AA
        bne LD954
        ldy #$03

LD964:
        lda $C08C,x
        bpl LD964
        cmp #$96
        bne LD954
        lda #$00

LD96F:
        sta $57

LD971:
        lda $C08C,x
        bpl LD971
        rol a
        sta $56

LD979:
        lda $C08C,x
        bpl LD979
        and $56
        sta a:$005C,y
        eor $57
        dey
        bpl LD96F
        tay
        bne LD942

LD98B:
        lda $C08C,x
        bpl LD98B
        cmp #$DE
        bne LD942
        nop

LD995:
        lda $C08C,x
        bpl LD995
        cmp #$AA
        bne LD942

LD99E:
        clc
        rts

LD9A0:
        stx $5B
        sta $5A
        cmp $0478
        beq LD9FC
        lda #$00
        sta $56

LD9AD:
        lda $0478
        sta $57
        sec
        sbc $5A
        beq LD9EA
        bcs LD9C0
        eor #$FF
        inc $0478
        bcc LD9C5

LD9C0:
        adc #$FE
        dec $0478

LD9C5:
        cmp $56
        bcc LD9CB
        lda $56

LD9CB:
        cmp #$0C
        bcs LD9D0
        tay

LD9D0:
        sec
        jsr LD9EE
        lda $DA11,y
        jsr LDA00
        lda $57
        clc
        jsr LD9F1
        lda $DA1D,y
        jsr LDA00
        inc $56
        bne LD9AD

LD9EA:
        jsr LDA00
        clc

LD9EE:
        lda $0478

LD9F1:
        and #$03
        rol a
        ora $5B
        tax
        lda $C080,x
        ldx $5B

LD9FC:
        rts

; File +$0BFD, 3 unclassified bytes
        .byte $AA, $A0, $A0  ; ? *  

LDA00:
        ldx #$11

LDA02:
        dex
        bne LDA02
        inc $46
        bne LDA0B
        inc $47

LDA0B:
        sec
        sbc #$01
        bne LDA00
        rts

; step delays and 64 legal disk nibbles
        .byte $01,$30,$28,$24,$20,$1E,$1D,$1C,$1C,$1C,$1C,$1C
        .byte $70,$2C,$26,$22,$1F,$1E,$1D,$1C,$1C,$1C,$1C,$1C
        .byte $96,$97,$9A,$9B,$9D,$9E,$9F,$A6,$A7,$AB,$AC,$AD
        .byte $AE,$AF,$B2,$B3,$B4,$B5,$B6,$B7,$B9,$BA,$BB,$BC
        .byte $BD,$BE,$BF,$CB,$CD,$CE,$CF,$D3,$D6,$D7,$D9,$DA
        .byte $DB,$DC,$DD,$DE,$DF,$E5,$E6,$E7,$E9,$EA,$EB,$EC
        .byte $ED,$EE,$EF,$F2,$F3,$F4,$F5,$F6,$F7,$F9,$FA,$FB
        .byte $FC,$FD,$FE,$FF
; File +$0C69, 493 unclassified bytes
        .byte $B3,$B3,$A0,$E0,$B3,$C3,$C5,$B3,$A0,$E0,$B3,$C3 ; ?
        .byte $C5,$B3,$A0,$E0,$B3,$B3,$C5,$AA,$A0,$82,$B3,$B3 ; ?
        .byte $C5,$AA,$A0,$82,$C5,$B3,$B3,$AA,$88,$82,$C5,$B3 ; ?
        .byte $B3,$AA,$88,$82,$C5,$C4,$B3,$B0,$88,$00,$01,$98 ; ?
        .byte $99,$02,$03,$9C,$04,$05,$06,$A0,$A1,$A2,$A3,$A4 ; ?
        .byte $A5,$07,$08,$A8,$A9,$AA,$09,$0A,$0B,$0C,$0D,$B0 ; ?
        .byte $B1,$0E,$0F,$10,$11,$12,$13,$B8,$14,$15,$16,$17 ; ?
        .byte $18,$19,$1A,$C0,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$C8 ; ?
        .byte $C9,$CA,$1B,$CC,$1C,$1D,$1E,$D0,$D1,$D2,$1F,$D4 ; ?
        .byte $D5,$20,$21,$D8,$22,$23,$24,$25,$26,$27,$28,$E0 ; ?
        .byte $E1,$E2,$E3,$E4,$29,$2A,$2B,$E8,$2C,$2D,$2E,$2F ; ?
        .byte $30,$31,$32,$F0,$F1,$33,$34,$35,$36,$37,$38,$F8 ; ?
        .byte $39,$3A,$3B,$3C,$3D,$3E,$3F,$16,$3F,$21,$3E,$3F ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03 ; ?
        .byte $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; ?
        .byte $00 ; ?

LDC56:
        sec
        lda $C08D,x
        lda $C08E,x
        bmi LDCBD
        lda #$FF
        sta $C08F,x
        cmp $C08C,x
        pha
        pla

LDC69:
        jsr LDCC3
        jsr LDCC3
        sta $C08D,x
        cmp $C08C,x
        nop
        dey
        bne LDC69
        lda #$D5
        jsr LDCD5
        lda #$AA
        jsr LDCD5
        lda #$96
        jsr LDCD5
        lda $41
        jsr LDCC4
        lda $44
        jsr LDCC4
        lda $3F
        jsr LDCC4
        lda $41
        eor $44
        eor $3F
        pha
        lsr a
        ora $3E
        sta $C08D,x
        lda $C08C,x
        pla
        ora #$AA
        jsr LDCD4
        lda #$DE
        jsr LDCD5
        lda #$AA
        jsr LDCD5
        lda #$EB
        jsr LDCD5
        clc

LDCBD:
        lda $C08E,x
        lda $C08C,x

LDCC3:
        rts

LDCC4:
        pha
        lsr a
        ora $3E
        sta $C08D,x
        cmp $C08C,x
        pla
        nop
        nop
        nop
        ora #$AA

LDCD4:
        nop

LDCD5:
        nop
        pha
        pla
        sta $C08D,x
        cmp $C08C,x
        rts

; File +$0EDF, 33 unclassified bytes
        .byte $88, $A5, $E8, $91, $A0, $94, $88, $96, $E8, $91, $A0, $94  ; ? .%h. ...h. .
        .byte $88, $96, $91, $91, $C8, $94, $D0, $96, $91, $91, $C8, $94  ; ? ....H.P...H.
        .byte $D0, $96, $91, $A3, $C8, $A0, $A5, $85, $A4  ; ? P..#H %.$

rwts:
        sty $48
        sta $49
        ldy #$02
        sty $06F8
        ldy #$04
        sty $04F8
        ldy #$01
        lda ($48),y
        tax
        ldy #$0F
        cmp ($48),y
        beq LDD34
        txa
        pha
        lda ($48),y
        tax
        pla
        pha
        sta ($48),y
        lda $C08E,x

LDD25:
        ldy #$08
        lda $C08C,x

LDD2A:
        cmp $C08C,x
        bne LDD25
        dey
        bne LDD2A
        pla
        tax

LDD34:
        lda $C08E,x
        lda $C08C,x
        ldy #$08

LDD3C:
        lda $C08C,x
        pha
        pla
        pha
        pla
        stx $05F8
        cmp $C08C,x
        bne LDD4E
        dey
        bne LDD3C

LDD4E:
        php
        lda $C089,x
        ldy #$06

LDD54:
        lda ($48),y
        sta a:$0036,y
        iny
        cpy #$0A
        bne LDD54
        ldy #$03
        lda ($3C),y
        sta $47
        ldy #$02
        lda ($48),y
        ldy #$10
        cmp ($48),y
        beq LDD74
        sta ($48),y
        plp
        ldy #$00
        php

LDD74:
        ror a
        bcc LDD7C
        lda $C08A,x
        bcs LDD7F

LDD7C:
        lda $C08B,x

LDD7F:
        ror $35
        plp
        php
        bne LDD90
        ldy #$07

LDD87:
        jsr LDA00
        dey
        bne LDD87
        ldx $05F8

LDD90:
        ldy #$04
        lda ($48),y
        jsr LDE5A
        plp
        bne LDDAB
        ldy $47
        bpl LDDAB

LDD9E:
        ldy #$12

LDDA0:
        dey
        bne LDDA0
        inc $46
        bne LDD9E
        inc $47
        bne LDD9E

LDDAB:
        ldy #$0C
        lda ($48),y
        beq LDE0B
        cmp #$04
        beq LDE0D
        ror a
        php
        bcs LDDBC
        jsr LD800

LDDBC:
        ldy #$30
        sty $0578

LDDC1:
        ldx $05F8
        jsr LD944
        bcc LDDED

LDDC9:
        dec $0578
        bpl LDDC1

LDDCE:
        lda $0478
        pha
        lda #$60
        jsr LDE95
        dec $06F8
        beq LDE04
        lda #$04
        sta $04F8
        lda #$00
        jsr LDE5A
        pla

LDDE7:
        jsr LDE5A
        jmp LDDBC

LDDED:
        ldy $5E
        cpy $0478
        beq LDE10
        lda $0478
        pha
        tya
        jsr LDE95
        pla
        dec $04F8
        bne LDDE7
        beq LDDCE

LDE04:
        pla
        lda #$40

LDE07:
        plp
        jmp LDE48

LDE0B:
        beq LDE46

LDE0D:
        jmp LDEAF

LDE10:
        ldy #$03
        lda ($48),y
        pha
        lda $5F
        ldy #$0E
        sta ($48),y
        pla
        beq LDE26
        cmp $5F
        beq LDE26
        lda #$20
        bne LDE07

LDE26:
        ldy #$05
        lda ($48),y
        tay
        nop
        nop
        nop
        cmp $5D
        bne LDDC9
        plp
        bcc LDE51
        jsr LD8DC
        php
        bcs LDDC9
        plp
        ldx #$00
        stx $56
        jsr LD8C2
        ldx $05F8

LDE46:
        clc

        .byte $24 ; BIT zp consumes SEC on successful return

LDE48:
        sec
        ldy #$0D
        sta ($48),y
        lda $C088,x
        rts

LDE51:
        jsr LD82A
        bcc LDE46
        lda #$10
        bcs LDE48

LDE5A:
        pha
        ldy #$01
        lda ($3C),y
        ror a
        pla
        bcc LDE6B
        asl a
        jsr LDE6B
        lsr $0478
        rts

LDE6B:
        sta $5A
        jsr LDE8E
        lda $0478,y
        bit $35
        bmi LDE7A
        lda $04F8,y

LDE7A:
        sta $0478
        lda $5A
        bit $35
        bmi LDE88
        sta $04F8,y
        bpl LDE8B

LDE88:
        sta $0478,y

LDE8B:
        jmp LD9A0

LDE8E:
        txa
        lsr a
        lsr a
        lsr a
        lsr a
        tay
        rts

LDE95:
        pha
        ldy #$02
        lda ($48),y
        ror a
        ror $35
        jsr LDE8E
        pla
        asl a
        bit $35
        bmi LDEAB
        sta $04F8,y
        bpl LDEAE

LDEAB:
        sta $0478,y

LDEAE:
        rts

LDEAF:
        ldy #$03
        lda ($48),y
        sta $41
        lda #$AA
        sta $3E
        ldy #$56
        lda #$00
        sta $44

LDEBF:
        sta $DBFF,y
        dey
        bne LDEBF

LDEC5:
        sta $DB00,y
        dey
        bne LDEC5
        lda #$50
        jsr LDE95
        lda #$28
        sta $45

LDED4:
        lda $44
        jsr LDE5A
        jsr LDF0D
        lda #$08
        bcs LDF04
        lda #$30
        sta $0578

LDEE5:
        sec
        dec $0578
        beq LDF04
        jsr LD944
        bcs LDEE5
        lda $5D
        bne LDEE5
        jsr LD8DC
        bcs LDEE5
        inc $44
        lda $44
        cmp #$23
        bcc LDED4
        clc
        bcc LDF09

LDF04:
        ldy #$0D
        sta ($48),y
        sec

LDF09:
        lda $C088,x
        rts

LDF0D:
        lda #$00
        sta $3F
        ldy #$80
        bne LDF17

LDF15:
        ldy $45

LDF17:
        jsr LDC56
        bcs LDF87
        jsr LD82A
        bcs LDF87
        inc $3F
        lda $3F
        cmp #$10
        bcc LDF15
        ldy #$0F
        sty $3F
        lda #$30
        sta $0578

LDF32:
        sta $DFA8,y
        dey
        bpl LDF32
        ldy $45

LDF3A:
        jsr LDF87
        jsr LDF87
        jsr LDF87
        pha
        pla
        nop
        dey
        bne LDF3A
        jsr LD944
        bcs LDF71
        lda $5D
        beq LDF67
        lda #$10
        cmp $45
        lda $45
        sbc #$01
        sta $45
        cmp #$05
        bcs LDF71
        sec
        rts

LDF62:
        jsr LD944
        bcs LDF6C

LDF67:
        jsr LD8DC
        bcc LDF88

LDF6C:
        dec $0578
        bne LDF62

LDF71:
        jsr LD944
        bcs LDF81
        lda $5D
        cmp #$0F
        bne LDF81
        jsr LD8DC
        bcc LDF0D

LDF81:
        dec $0578
        bne LDF71
        sec

LDF87:
        rts

LDF88:
        ldy $5D
        lda $DFA8,y
        bmi LDF6C
        lda #$FF
        sta $DFA8,y
        dec $3F
        bpl LDF62
        lda $44
        bne LDFA6
        lda $45
        cmp #$10
        bcc LDF87
        dec $45
        dec $45

LDFA6:
        clc
        rts

; File +$11A8, 88 unclassified bytes
        .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF  ; ? ............
        .byte $FF, $FF, $FF, $FF, $00, $0D, $0B, $09, $07, $05, $03, $01  ; ? ............
        .byte $0E, $0C, $0A, $08, $06, $04, $02, $0F, $20, $93, $FE, $AD  ; ? ........ .~-
        .byte $81, $C0, $AD, $81, $C0, $A9, $00, $8D, $00, $E0, $4C, $44  ; ? .@-.@)...`LD
        .byte $B7, $00, $00, $00, $8D, $63, $AA, $8D, $70, $AA, $8D, $71  ; ? 7....c*.p*.q
        .byte $AA, $60, $20, $5B, $A7, $8C, $B7, $AA, $60, $20, $7E, $AE  ; ? *` ['.7*` ~.
        .byte $AE, $9B, $B3, $9A, $20, $16, $A3, $BA, $8E, $9B, $B3, $A9  ; ? ..3. .#:..3)
        .byte $09, $4C, $85, $B3  ; ? .L.3
