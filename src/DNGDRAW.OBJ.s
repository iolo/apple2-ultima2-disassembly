; DNGDRAW.OBJ | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
world_x              = $0000
world_y              = $0001
tile_n               = $0013
tile_s               = $0014
graphics             = $C050
hires                = $C057

.org $8900

; Copy facing vector to $C3/C4 and branch on $FB before the perspective passes.
dungeon_view:
        lda $02
        sta $C3
        lda $03
        sta $C4
        lda $FB
        beq L8915
        jsr sample_depths
        jsr perspective
        jsr draw_monster

L8915:
        lda $02
        sta $C3
        lda $03
        sta $C4
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        jsr floor_cell
        sta $12
        lda world_x
        clc
        adc $C3
        sta $F4
        lda world_y
        clc
        adc $C4
        sta $F5
        jsr floor_cell
        sta tile_n
        lda world_x
        sec
        sbc $C3
        sta $F4
        lda world_y
        sec
        sbc $C4
        sta $F5
        jsr floor_cell
        sta tile_s
        rts

sample_depths:
        clc
        lda world_x
        sta $B5
        adc $C4
        sta $B3
        sec
        lda world_y
        sta $B6
        sbc $C3
        sta $B4
        sec
        lda world_x
        sbc $C4
        sta $B7
        clc
        lda world_y
        adc $C3
        sta $B8
        ldx #$00

sample_column:
        lda $B3
        and #$3F
        sta $F4
        clc
        adc $C3
        sta $B3
        lda $B4
        and #$3F
        sta $F5
        clc
        adc $C4
        sta $B4
        jsr floor_cell
        and #$F0
        sta $C9,x
        lda $B5
        and #$3F
        sta $F4
        clc
        adc $C3
        sta $B5
        lda $B6
        and #$3F
        sta $F5
        clc
        adc $C4
        sta $B6
        jsr floor_cell
        and #$F0
        sta $D1,x
        jsr floor_cell
        and #$07
        sta $90,x
        lda $B7
        and #$3F
        sta $F4
        clc
        adc $C3
        sta $B7
        lda $B8
        and #$3F
        sta $F5
        clc
        adc $C4
        sta $B8
        jsr floor_cell
        and #$F0
        sta $80,x
        inx
        cpx #$08
        bcc sample_column
        rts

perspective:
        jsr clear_view
        bit hires
        bit graphics
        lda #$00
        sta $C2
        jsr L8BD0

L89E7:
        ldx $C2
        lda $D1,x
        bpl L8A0E
        jsr L8BD0
        lda $D1,x
        and #$40
        beq L8A6F
        lda $D1,x
        and #$20
        bne L8A6F
        jsr L8C07
        lda $C2
        bne L8A6F
        inc $C2
        lda $C2
        cmp #$08
        bcs L8A6F
        jmp L89E7

L8A0E:
        lda $D1,x
        and #$20
        beq L8A17
        jsr L8C96

L8A17:
        lda $D1,x
        and #$10
        beq L8A23
        jsr L8CD8
        jmp L8A2C

L8A23:
        lda $D1,x
        and #$40
        beq L8A2C
        jsr L8D45

L8A2C:
        lda $C9,x
        bpl L8A45
        jsr L8B70
        lda $C9,x
        and #$40
        beq L8A48
        lda $C9,x
        and #$20
        bne L8A48
        jsr L8C34
        jmp L8A48

L8A45:
        jsr L8AF4

L8A48:
        lda $80,x
        bpl L8A61
        jsr L8BA0
        lda $80,x
        and #$40
        beq L8A64
        lda $80,x
        and #$20
        bne L8A64
        jsr L8C66
        jmp L8A64

L8A61:
        jsr L8B32

L8A64:
        inc $C2
        lda $C2
        cmp #$07
        bcs L8A6F
        jmp L89E7

L8A6F:
        rts

; perspective edge masks indexed by depth
        .byte $00, $40, $60, $70, $78, $7C, $7E, $7F, $7F, $7F, $FF, $BF  ;   .@`px|~....?
        .byte $9F, $8F, $87, $83, $81, $80, $80, $80, $00, $20, $30, $38  ;   ......... 08
        .byte $3C, $3E, $3F, $3F, $7F, $5F, $4F, $47, $43, $41, $40, $40  ;   <>??._OGCA@@
        .byte $10, $48, $64, $72, $79, $7C, $7F, $7F, $30, $58, $6C, $76  ;   .Hdry|..0Xlv
        .byte $7B, $7C, $7F, $7F, $EF, $B7, $9B, $8D, $86, $83, $80, $80  ;   {|..o7......
        .byte $CF, $A7, $93, $89, $84, $83, $80, $80, $77, $5B, $4D, $46  ;   O'......w[MF
        .byte $42, $40, $40, $40, $67, $53, $49, $44, $42, $40, $40, $40  ;   B@@@gSIDB@@@
        .byte $2A, $35, $3B, $3D, $3E, $3F, $3F, $3F, $08, $24, $32, $39  ;   *5;=>???.$29
        .byte $3C, $3E, $3F, $3F, $18, $2C, $36, $3A, $3D, $3E, $3F, $3F  ;   <>??.,6:=>??
        .byte $77, $5B, $4D, $46, $43, $41, $40, $40, $67, $53, $49, $45  ;   w[MFCA@@gSIE
        .byte $42, $41, $40, $40, $6F, $57, $4B, $45, $42, $40, $40, $40  ;   BA@@oWKEB@@@

L8AF4:
        ldx $C2
        lda $8A70,x
        sta $B9
        sta $BB
        lda $8A84,x
        sta $BA
        lda $8A8C,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A85,x
        sta $BA
        sta $BC
        lda $8A71,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8A8D,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A70,x
        sta $BB
        jsr draw_line
        ldx $C2
        rts

L8B32:
        ldx $C2
        lda $8A7A,x
        sta $B9
        sta $BB
        lda $8A84,x
        sta $BA
        lda $8A8C,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A85,x
        sta $BA
        sta $BC
        lda $8A7B,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8A8D,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A7A,x
        sta $BB
        jsr draw_line
        ldx $C2
        rts

L8B70:
        ldx $C2
        lda $8A70,x
        sta $B9
        lda $8A71,x
        sta $BB
        lda $8A84,x
        sta $BA
        lda $8A85,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A70,x
        sta $BB
        lda $8A8C,x
        sta $BC
        lda $8A8D,x
        sta $BA
        jsr draw_line
        ldx $C2
        rts

L8BA0:
        ldx $C2
        lda $8A7A,x
        sta $B9
        lda $8A7B,x
        sta $BB
        lda $8A84,x
        sta $BA
        lda $8A85,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A7A,x
        sta $BB
        lda $8A8C,x
        sta $BC
        lda $8A8D,x
        sta $BA
        jsr draw_line
        ldx $C2
        rts

L8BD0:
        ldx $C2
        lda $8A70,x
        sta $B9
        lda $8A84,x
        sta $BA
        sta $BC
        lda $8A7A,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8A8C,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A70,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8A84,x
        sta $BC
        jsr draw_line
        ldx $C2
        rts

L8C07:
        ldx $C2
        lda $8A71,x
        sta $B9
        sta $BB
        lda $8A8C,x
        sta $BA
        lda $8A85,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A7B,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8A8C,x
        sta $BC
        jsr draw_line
        ldx $C2
        rts

L8C34:
        ldx $C2
        lda $8A94,x
        sta $B9
        sta $BB
        lda $8AB4,x
        sta $BA
        lda $8A85,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A9C,x
        sta $BB
        lda $8AC4,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8ABC,x
        sta $BC
        jsr draw_line
        ldx $C2
        rts

L8C66:
        ldx $C2
        lda $8AA4,x
        sta $B9
        sta $BB
        lda $8AB4,x
        sta $BA
        lda $8A85,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8AAC,x
        sta $BB
        lda $8AC4,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8ABC,x
        sta $BC
        jsr draw_line
        rts

L8C96:
        ldx $C2
        lda $8A95,x
        sta $B9
        lda $8A9D,x
        sta $BB
        lda $8ADC,x
        sta $BA
        lda $8AE4,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8AAD,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8AA5,x
        sta $BB
        lda $8ADC,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A95,x
        sta $BB
        jsr draw_line
        jsr L8D1A
        ldx $C2
        rts

L8CD8:
        ldx $C2
        lda $8A95,x
        sta $B9
        lda $8A9D,x
        sta $BB
        lda $8ACC,x
        sta $BA
        lda $8AD4,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8AAD,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8AA5,x
        sta $BB
        lda $8ACC,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A95,x
        sta $BB
        jsr draw_line
        jsr L8D1A
        ldx $C2
        rts

L8D1A:
        ldx $C2
        lda #$7F
        sta $B9
        sta $BB
        lda $8ACC,x
        sta $BA
        lda $8ADC,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda #$80
        sta $B9
        sta $BB
        lda $8ACC,x
        sta $BA
        lda $8ADC,x
        sta $BC
        jsr draw_line
        rts

L8D45:
        lda $8A72,x
        sta $B9
        lda $8AEC,x
        sta $BA
        sta $BC
        lda $8A7D,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8AB4,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A72,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8AEC,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A73,x
        sta $BB
        lda $8ABC,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A7C,x
        sta $BB
        jsr draw_line
        ldx $C2
        lda $8AEC,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A7D,x
        sta $BB
        lda $8AB4,x
        sta $BC
        jsr draw_line
        ldx $C2
        lda $8A7D,x
        sta $B9
        lda $8AEC,x
        sta $BA
        lda $8A7C,x
        sta $BB
        lda $8ABC,x
        sta $BC
        jsr draw_line
        ldx $C2
        rts

; Walk from $B9/BA toward $BB/BC. Choose major axis by absolute deltas and accumulate error.
draw_line:
        lda $BB
        cmp $B9
        bne L8DD2
        lda $BC
        cmp $BA
        bne L8DD2
        rts

L8DD2:
        sec
        lda $BB
        sbc $B9
        sta $C3
        bcs L8DE8
        eor #$FF
        sta $C3
        inc $C3
        lda #$FF
        sta $BD
        jmp L8DEC

L8DE8:
        lda #$01
        sta $BD

L8DEC:
        sec
        lda $BC
        sbc $BA
        sta $C4
        bcs L8E02
        eor #$FF
        sta $C4
        inc $C4
        lda #$FF
        sta $BE
        jmp L8E06

L8E02:
        lda #$01
        sta $BE

L8E06:
        lda $C3
        cmp $C4
        bcs L8E0F
        jmp L8E3A

L8E0F:
        lda $C3
        sta $BF
        lsr a
        sta $C0

L8E16:
        clc
        lda $C0
        adc $C4
        sta $C0
        sec
        sbc $C3
        bcc L8E2B
        sta $C0
        clc
        lda $BA
        adc $BE
        sta $BA

L8E2B:
        clc
        lda $B9
        adc $BD
        sta $B9
        jsr L8FB6
        dec $BF
        bne L8E16
        rts

L8E3A:
        lda $C4
        sta $BF
        lsr a
        sta $C0

L8E41:
        clc
        lda $C0
        adc $C3
        sta $C0
        sec
        sbc $C4
        bcc L8E56
        sta $C0
        clc
        lda $B9
        adc $BD
        sta $B9

L8E56:
        clc
        lda $BA
        adc $BE
        sta $BA
        jsr L8FB6
        dec $BF
        bne L8E41
        rts

; Use $1F to select a fill pattern. $B9/BA are the dot coordinates. $FE/FF selects the HGR row.
pattern_dot:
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
        lda $1F
        beq L8E92
        cmp #$01
        beq L8EA4
        cmp #$02
        beq L8EB1
        cmp #$03
        beq L8ED0
        cmp #$04
        beq L8EDD
        jmp L8E9A

L8E92:
        lda $49D0,x
        ora ($FE),y
        sta ($FE),y
        rts

L8E9A:
        lda $49D0,x
        eor #$7F
        and ($FE),y
        sta ($FE),y
        rts

L8EA4:
        lda $8EE8,y
        eor #$7F
        and $49D0,x
        bne L8E92
        jmp L8FD4

L8EB1:
        lda $8EE8,y
        and $49D0,x
        bne L8E92
        jmp L8FD4

L8EBC:
        lda $49D0,x
        ora #$80
        ora ($FE),y
        sta ($FE),y
        rts

L8EC6:
        lda $49D0,x
        eor #$FF
        and ($FE),y
        sta ($FE),y
        rts

L8ED0:
        lda $8EE8,y
        eor #$7F
        and $49D0,x
        beq L8EC6
        jmp L8EBC

L8EDD:
        lda $8EE8,y
        and $49D0,x
        beq L8EC6
        jmp L8EBC

; alternating HGR dot pattern
        .byte $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A  ;   U*U*U*U*U*U*
        .byte $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A  ;   U*U*U*U*U*U*
        .byte $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A  ;   U*U*U*U*U*U*
        .byte $55, $2A, $55, $2A  ;   U*U*

; Expand one monster point to a 4 by 4 square.
monster_square:
        lda $04
        clc
        asl a
        asl a
        sta $BB
        sta $B9
        adc #$04
        sta $BD
        lda $05
        clc
        asl a
        asl a
        sta $BC
        sta $BA
        adc #$04
        sta $BE

L8F2A:
        jsr pattern_dot
        inc $B9
        lda $B9
        cmp $BD
        bcc L8F2A
        lda $BB
        sta $B9
        inc $BA
        lda $BA
        cmp $BE
        bcc L8F2A
        rts

; A = cell on floor $F6, 16 by 16 cells per page.
floor_cell:
        lda $F6
        clc
        adc #$10
        sta $FD
        lda $F5
        asl a
        asl a
        asl a
        asl a
        adc $F4
        sta $FC
        ldy #$00
        lda ($FC),y
        rts

draw_monster:
        inc $C2
        ldx #$00

L8F5C:
        inx
        cpx $C2
        bcc L8F62
        rts

L8F62:
        lda $90,x
        beq L8F5C
        cpx #$01
        beq near_monster
        lda #$08
        sta $FD
        lda $8FAE,x
        sta $FC
        lda $FD
        ldx $FC
        jmp read_point

near_monster:
        clc
        adc #$08
        sta $FD
        lda #$00
        sta $FC

; Zero X ends the stream. Split the following byte into Y and a three-bit fill style.
; X coordinate zero is the sentinel. At depth one use page $08 plus monster number.
read_point:
        ldy #$00
        lda ($FC),y
        bne L8F8A
        rts

L8F8A:
        sta $04
        jsr advance_point
        lda ($FC),y
        and #$1F
        sta $05
        lda ($FC),y
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        sta $1F
        jsr advance_point
        jsr monster_square
        jmp read_point

advance_point:
        inc $FC
        bne L8FAD
        inc $FD

L8FAD:
        rts

; Offsets in page $08 for distant monster points, indexed by depth
        .byte $00, $00, $80, $C0, $E0, $F0, $F8, $FC  ;   ...@`px|

L8FB6:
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

L8FD4:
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

clear_view:
        ldx #$01

L8FF6:
        lda $4733,x
        clc
        adc #$01
        sta $900A
        lda $47F3,x
        sta $900B
        ldy #$25
        lda #$00

L9009:
        sta $FFFF,y
        dey
        bpl L9009
        inx
        cpx #$91
        bcc L8FF6
        rts
