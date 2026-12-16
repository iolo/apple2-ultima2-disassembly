; STD.SUBS.OBJ | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
world_x              = $0000
world_y              = $0001
object_x             = $4D00
object_y             = $4D20
read_key             = $970C
put_char             = $9712
speaker              = $C030

print_ax             = $9700
inverse_on           = $9715
inverse_off          = $9718
save_speed           = $971E
restore_speed        = $9721
clear_to_edge        = $9739
sex_key              = $4E10
hp_hi                = $4E1B
hp_lo                = $4E1C
food_hi              = $4E1D
food_lo              = $4E1E
exp_hi               = $4E20
exp_lo               = $4E21
gold_hi              = $4E22
gold_lo              = $4E23
.org $4000

object_direction:
        jmp signed_steps

object_delta:
        jmp subtract_object

print_inline:
        jmp print_string

invert_view:
        jmp L40A1

print_sex:
        jmp L40CF

print_name:
        jmp L40EA

item_name:
        jmp print_item

map_cell:
        jmp lookup_tile

sound_chirp:
        jmp L4395

sound_1b:
        jmp L43AF

sound_1e:
        jmp L43D6

sound_21:
        jmp L43F1

sound_24:
        jmp L4414

sound_27:
        jmp L4429

sound_2a:
        jmp L443E

play_sweep:
        jmp L4449

sound_30:
        jmp L44BF

sound_33:
        jmp L44CA

sign:
        jmp L44D5

L4039:
        jmp L44E1

absolute_value:
        jmp magnitude

show_stats:
        jmp draw_status

read_two_digits:
        jmp L4581

cursor_xy:
        jmp L45AD

; ADC uses incoming carry. Replace $DE with old $DF and $DF with the sum. A holds the new byte.
random_byte:
        jmp mix_random

flash_direction:
        jmp L45C0

toggle_shape:
        jmp xor_shape

draw_dot:
        jmp plot_dot

signed_steps:
        sec
        lda world_x
        sbc object_x,x
        asl a
        asl a
        jsr sign
        sta $17
        sec
        lda world_y
        sbc object_y,x
        asl a
        asl a
        jsr sign
        sta $18
        rts

subtract_object:
        sec
        lda world_x
        sbc object_x,x
        sta $17
        sec
        lda world_y
        sbc object_y,x
        sta $18
        rts

; Read NUL text from the return address via $FE/FF. Force bit 7 on output.
; Push the address of the terminator so RTS resumes immediately after the string.
print_string:
        pla
        sta $FE
        pla
        sta $FF
        ldy #$00

L4088:
        inc $FE
        bne L408E
        inc $FF

L408E:
        lda ($FE),y
        beq L409A
        ora #$80
        jsr put_char
        jmp L4088

L409A:
        lda $FF
        pha
        lda $FE
        pha
        rts

L40A1:
        txa
        pha
        ldx #$01

L40A5:
        lda $4733,x
        clc
        adc #$01
        sta $40C2
        sta $40BD
        lda $47F3,x
        sta $40C3
        sta $40BE
        ldy #$25

L40BC:
        lda $FFFF,y
        eor #$FF
        sta $FFFF,y
        dey
        bpl L40BC
        inx
        cpx #$91
        bcc L40A5
        pla
        tax
        rts

L40CF:
        lda sex_key
        cmp #$CD
        bne L40DF
        jsr print_inline
        high_text "Male"
        .byte $00
        rts

L40DF:
        jsr print_inline
        high_text "Female"
        .byte $00
        rts

L40EA:
        lda #$00
        sta $FC
        lda #$4E
        sta $FD
        ldx #$00

L40F4:
        lda ($FC,x)
        beq L4101
        jsr put_char
        jsr L411D
        jmp L40F4

L4101:
        rts

print_item:
        tay
        lda $42F2,y
        sta $4112
        lda $432B,y
        sta $4113
        ldy #$00

L4111:
        lda $FFFF,y
        beq L411C
        jsr put_char
        iny
        bne L4111

L411C:
        rts

L411D:
        lda $FC
        clc
        adc #$01
        sta $FC
        lda $FD
        adc #$00
        sta $FD
        rts

; NUL-separated item and character names with split pointer tables
        .byte $00, $C9, $00, $C9, $00, $CF, $00, $C9, $00, $C9, $00, $CE  ;   .I.I.O.I.I.N
        .byte $00, $CE, $00, $CE, $00, $CE, $00, $CE, $00, $CE, $00, $CE  ;   .N.N.N.N.N.N
        .byte $00, $CE, $00, $CE, $00, $CE, $00, $CE, $00, $CE, $00, $CF  ;   .N.N.N.N.N.O
        .byte $00, $C8, $E1, $EE, $E4, $F3, $00, $C4, $E1, $E7, $E7, $E5  ;   .Hands.Dagge
        .byte $F2, $00, $CD, $E1, $E3, $E5, $00, $C1, $F8, $E5, $00, $C2  ;   r.Mace.Axe.B
        .byte $EF, $F7, $00, $D3, $F7, $EF, $F2, $E4, $00, $C7, $F2, $E5  ;   ow.Sword.Gre
        .byte $E1, $F4, $A0, $D3, $F7, $EF, $F2, $E4, $00, $CC, $E9, $E7  ;   at Sword.Lig
        .byte $E8, $F4, $A0, $D3, $F7, $EF, $F2, $E4, $00, $D0, $E8, $E1  ;   ht Sword.Pha
        .byte $F3, $E5, $F2, $00, $D1, $F5, $E9, $E3, $EB, $A0, $D3, $F7  ;   ser.Quick Sw
        .byte $EF, $F2, $E4, $00, $D3, $EB, $E9, $EE, $00, $C3, $EC, $EF  ;   ord.Skin.Clo
        .byte $F4, $E8, $00, $CC, $E5, $E1, $F4, $E8, $E5, $F2, $00, $C3  ;   th.Leather.C
        .byte $E8, $E1, $E9, $EE, $00, $D0, $EC, $E1, $F4, $E5, $00, $D2  ;   hain.Plate.R
        .byte $E5, $E6, $EC, $E5, $E3, $F4, $00, $D0, $EF, $F7, $E5, $F2  ;   eflect.Power
        .byte $00, $CE, $EF, $EE, $E5, $00, $CC, $E9, $E7, $E8, $F4, $00  ;   .None.Light.
        .byte $C4, $EF, $F7, $EE, $A0, $CC, $E1, $E4, $E4, $E5, $F2, $00  ;   Down Ladder.
        .byte $D5, $F0, $A0, $CC, $E1, $E4, $E4, $E5, $F2, $00, $D0, $E1  ;   Up Ladder.Pa
        .byte $F3, $F3, $F7, $E1, $EC, $EC, $00, $D3, $F5, $F2, $E6, $E1  ;   sswall.Surfa
        .byte $E3, $E5, $00, $D0, $F2, $E1, $F9, $E5, $F2, $00, $CD, $E1  ;   ce.Prayer.Ma
        .byte $E7, $E9, $E3, $A0, $CD, $E9, $F3, $F3, $E9, $EC, $E5, $00  ;   gic Missile.
        .byte $C2, $EC, $E9, $EE, $EB, $00, $CB, $E9, $EC, $EC, $00, $D2  ;   Blink.Kill.R
        .byte $E9, $EE, $E7, $00, $D7, $E1, $EE, $E4, $00, $D3, $F4, $E1  ;   ing.Wand.Sta
        .byte $E6, $E6, $00, $C2, $EF, $EF, $F4, $00, $C3, $EC, $EF, $E1  ;   ff.Boot.Cloa
        .byte $EB, $00, $C8, $E5, $EC, $ED, $00, $C7, $E5, $ED, $00, $C1  ;   k.Helm.Gem.A
        .byte $EE, $EB, $E8, $00, $D2, $E5, $E4, $A0, $C7, $E5, $ED, $00  ;   nkh.Red Gem.
        .byte $D3, $EB, $F5, $EC, $EC, $A0, $CB, $E5, $F9, $00, $C7, $F2  ;   Skull Key.Gr
        .byte $E5, $E5, $EE, $A0, $C7, $E5, $ED, $00, $C2, $F2, $E1, $F3  ;   een Gem.Bras
        .byte $F3, $A0, $C2, $F5, $F4, $F4, $EF, $EE, $00, $C2, $EC, $F5  ;   s Button.Blu
        .byte $E5, $A0, $D4, $E1, $F3, $F3, $EC, $E5, $00, $D3, $F4, $F2  ;   e Tassle.Str
        .byte $E1, $EE, $E7, $E5, $A0, $C3, $EF, $E9, $EE, $00, $C7, $F2  ;   ange Coin.Gr
        .byte $E5, $E5, $EE, $A0, $C9, $E4, $EF, $EC, $00, $D4, $F2, $E9  ;   een Idol.Tri
        .byte $AD, $CC, $E9, $F4, $E8, $E9, $F5, $ED, $00, $D3, $F4, $F2  ;   -Lithium.Str
        .byte $E5, $EE, $E7, $F4, $E8, $00, $C1, $E7, $E9, $EC, $E9, $F4  ;   ength.Agilit
        .byte $F9, $00, $D3, $F4, $E1, $ED, $E9, $EE, $E1, $00, $C3, $E8  ;   y.Stamina.Ch
        .byte $E1, $F2, $E9, $F3, $ED, $E1, $00, $D7, $E9, $F3, $E4, $EF  ;   arisma.Wisdo
        .byte $ED, $00, $C9, $EE, $F4, $E5, $EC, $EC, $E9, $E7, $E5, $EE  ;   m.Intelligen
        .byte $E3, $E5, $00, $C8, $F5, $ED, $E1, $EE, $00, $C5, $EC, $E6  ;   ce.Human.Elf
        .byte $00, $C4, $F7, $E1, $F2, $E6, $00, $C8, $EF, $E2, $E2, $E9  ;   .Dwarf.Hobbi
        .byte $F4, $00, $C6, $E9, $E7, $E8, $F4, $E5, $F2, $00, $C3, $EC  ;   t.Fighter.Cl
        .byte $E5, $F2, $E9, $E3, $00, $D7, $E9, $FA, $E1, $F2, $E4, $00  ;   eric.Wizard.
        .byte $D4, $E8, $E9, $E5, $E6, $00, $50, $56, $5D, $62, $66, $6A  ;   Thief.PV]bfj
        .byte $70, $7C, $88, $8F, $9B, $A0, $A6, $AE, $B4, $BA, $C2, $C8  ;   p|... &.4:BH
        .byte $CD, $D3, $DF, $E9, $F2, $FA, $01, $0F, $15, $1A, $1F, $24  ;   MS_irz.....$
        .byte $2A, $2F, $35, $3A, $3E, $43, $4B, $55, $5F, $6C, $78, $85  ;   */5:>CKU_lx.
        .byte $90, $9C, $A5, $AD, $B5, $BE, $C5, $D2, $D8, $DC, $E2, $E9  ;   ..%-5>ERX\bi
        .byte $F1, $F8, $FF, $41, $41, $41, $41, $41, $41, $41, $41, $41  ;   qx.AAAAAAAAA
        .byte $41, $41, $41, $41, $41, $41, $41, $41, $41, $41, $41, $41  ;   AAAAAAAAAAAA
        .byte $41, $41, $41, $42, $42, $42, $42, $42, $42, $42, $42, $42  ;   AAABBBBBBBBB
        .byte $42, $42, $42, $42, $42, $42, $42, $42, $42, $42, $42, $42  ;   BBBBBBBBBBBB
        .byte $42, $42, $42, $42, $42, $42, $42, $42, $42, $42, $42, $42  ;   BBBBBBBBBBBB

; Input $F4=x and $F5=y (0..63). Return A=tile, Y=0 and $06/07 pointing to it.
; The two rotates place the low Y bits in bits 6 and 7 of the low address byte.
lookup_tile:
        ldy #$00
        lda $F5
        sta $07
        lda #$00
        tay
        lsr $07
        ror a
        lsr $07
        ror a
        adc $F4
        sta $06
        clc
        lda $07
        adc #$10
        sta $07
        lda ($06),y
        rts

; File +$0394, 1 unclassified bytes
        .byte $FF  ; ? .

L4395:
        jsr save_speed
        jsr chirp
        jsr restore_speed
        rts

chirp:
        ldx #$A0
        txa
        tay

L43A3:
        dex
        bne L43A3
        bit speaker
        dey
        tya
        tax
        bne L43A3
        rts

L43AF:
        jsr save_speed
        jsr L43B9
        jsr restore_speed
        rts

L43B9:
        lda #$40
        sta $FC
        lda #$E0
        sta $FD

L43C1:
        jsr random_byte
        ora $FD
        tax

L43C7:
        dex
        bne L43C7
        bit speaker
        dec $FD
        lda $FD
        cmp $FC
        bcs L43C1
        rts

L43D6:
        jsr save_speed
        jsr rising_delay
        jsr restore_speed
        rts

rising_delay:
        ldx #$00
        sta $FC

L43E4:
        inx
        bne L43E4
        bit speaker
        dec $FC
        ldx $FC
        bne L43E4
        rts

L43F1:
        jsr save_speed
        jsr noise
        jsr restore_speed
        rts

noise:
        lda #$08
        sta $FC
        lda #$00
        sta $FD

L4403:
        jsr random_byte
        ora $FD
        tax

L4409:
        dex
        bne L4409
        bit speaker
        dec $FC
        bne L4403
        rts

L4414:
        jsr save_speed
        jsr L441E
        jsr restore_speed
        rts

L441E:
        lda #$FF
        sta $FC
        lda #$00
        sta $FD
        jmp L4403

L4429:
        jsr save_speed
        jsr L4433
        jsr restore_speed
        rts

L4433:
        lda #$FF
        sta $FC
        lda #$C0
        sta $FD
        jmp L4403

L443E:
        lda #$80
        sta $FC
        lda #$40
        sta $FD
        jmp play_sweep

L4449:
        jsr save_speed
        jsr sound_sweep
        jsr restore_speed
        rts

; $FC seeds the long delay and $FD controls repetitions. Each inner loop toggles $C030 twice.
; Transfer delay counts between the two halves of the cycle, then reverse the sweep.
sound_sweep:
        lda a:$00FC
        sta $44BD
        lda #$01
        sta $44BC

L445E:
        lda a:$00FD

L4461:
        pha
        ldx $44BD

L4465:
        dex
        bne L4465
        bit speaker
        ldx $44BC

L446E:
        dex
        bne L446E
        bit speaker
        pla
        tax
        dex
        txa
        bne L4461
        lda $44BC
        clc
        adc #$01
        cmp #$1B
        beq L448D
        sta $44BC
        dec $44BD
        jmp L445E

L448D:
        lda a:$00FD

L4490:
        pha
        ldx $44BD

L4494:
        dex
        bne L4494
        bit speaker
        ldx $44BC

L449D:
        dex
        bne L449D
        bit speaker
        pla
        tax
        dex
        txa
        bne L4490
        lda $44BC
        sec
        sbc #$01
        cmp #$01
        beq L44BE
        sta $44BC
        inc $44BD
        jmp L448D

; two complementary speaker delays
        .byte $FF, $FF  ;   ..

L44BE:
        rts

L44BF:
        lda #$C0
        sta $FC
        lda #$18
        sta $FD
        jmp play_sweep

L44CA:
        lda #$FF
        sta $FC
        lda #$06
        sta $FD
        jmp play_sweep

L44D5:
        cmp #$00
        beq L44E0
        bpl L44DE
        lda #$FF
        rts

L44DE:
        lda #$01

L44E0:
        rts

L44E1:
        cmp #$00
        beq L44E0
        cmp #$20
        bcc L44DE
        lda #$FF
        rts

magnitude:
        cmp #$80
        bcc L44E0
        eor #$FF
        clc
        adc #$01
        rts

draw_status:
        lda #$27
        sta $21
        lda #$1F
        sta $24
        lda #$14
        sta $25
        jsr print_inline
        high_text "H.P. "
        .byte $00
        ldx hp_lo
        lda hp_hi
        bne L4516
        jsr inverse_on

L4516:
        jsr print_ax
        jsr inverse_off
        jsr clear_to_edge
        lda #$1F
        sta $24
        jsr print_inline
        .byte $0A
        high_text "Food "
        .byte $00
        ldx food_lo
        lda food_hi
        bne L4538
        jsr inverse_on

L4538:
        jsr print_ax
        jsr inverse_off
        jsr clear_to_edge
        lda #$1F
        sta $24
        jsr print_inline
        .byte $0A
        high_text "Exp. "
        .byte $00
        lda exp_hi
        ldx exp_lo
        jsr print_ax
        jsr clear_to_edge
        lda #$1F
        sta $24
        jsr print_inline
        .byte $0A
        high_text "Gold "
        .byte $00
        lda gold_hi
        ldx gold_lo
        jsr print_ax
        jsr clear_to_edge
        lda #$1D
        sta $21
        ldx #$00
        ldy #$17
        jsr cursor_xy
        rts

L4581:
        jsr read_key
        cmp #$B0
        bcc L4581
        cmp #$BA
        bcs L4581
        jsr put_char
        sec
        sbc #$B0
        asl a
        asl a
        asl a
        asl a
        sta $FC

L4598:
        jsr read_key
        cmp #$B0
        bcc L4598
        cmp #$BA
        bcs L4598
        jsr put_char
        sec
        sbc #$B0
        clc
        adc $FC
        rts

L45AD:
        stx $24
        sty $25
        jsr $9703
        rts

mix_random:
        lda $DE
        adc $DF
        ldx $DF
        stx $DE
        sta $DF
        rts

L45C0:
        lda #$6F
        sta $A2
        lda #$7E
        sta $A0
        lda #$00
        sta $A1
        lda $18
        cmp #$01
        beq L45E4
        cmp #$FF
        beq L45EC
        lda $17
        cmp #$01
        beq L45F4
        cmp #$FF
        beq L45FC
        jsr toggle_shape
        rts

L45E4:
        lda #$5F
        sta $A2
        jsr toggle_shape
        rts

L45EC:
        lda #$7F
        sta $A2
        jsr toggle_shape
        rts

L45F4:
        lda #$8C
        sta $A0
        jsr toggle_shape
        rts

L45FC:
        lda #$70
        sta $A0
        jsr toggle_shape
        rts

; A0 and A2 are screen coordinates. Preserve A/X/Y in $AB..AD. XOR nonzero bytes
; through the row pointer so repeating the call erases the same shape.
xor_shape:
        sta $AB
        stx $AC
        sty $AD
        lda $A2
        pha
        ldx $A0
        ldy $48AC,x
        sty $AA
        lda $93FD,x
        asl a
        tax
        lda $465E,x
        sta $A5
        lda $465F,x
        sta $A6
        ldx #$10
        stx $A8

L4627:
        ldy $A2
        lda $927D,y
        sta $A3
        lda $933D,y
        sta $A4
        ldx #$02
        stx $A9
        ldx #$00
        ldy $AA

L463B:
        lda ($A5,x)
        beq L4643
        eor ($A3),y
        sta ($A3),y

L4643:
        iny
        inc $A5
        bne L464A
        inc $A6

L464A:
        dec $A9
        bpl L463B
        dec $A2
        dec $A8
        bne L4627
        pla
        sta $A2
        lda $AB
        ldx $AC
        ldy $AD
        rts

; seven pointers to $466C and a 16-row image, three bytes per row
        .word $466C,$466C,$466C,$466C,$466C,$466C,$466C
        .byte $60,$03,$00
        .byte $78,$0F,$00
        .byte $7C,$1F,$00
        .byte $7E,$3F,$00
        .byte $7E,$3F,$00
        .byte $7F,$7F,$00
        .byte $7F,$7F,$00
        .byte $7F,$7F,$00
        .byte $7F,$7F,$00
        .byte $7F,$7F,$00
        .byte $7F,$7F,$00
        .byte $7E,$3F,$00
        .byte $7E,$3F,$00
        .byte $7C,$1F,$00
        .byte $78,$0F,$00
        .byte $60,$03,$00
; File +$069C, 7 unclassified bytes
        .byte $49,$FF,$85,$F6,$E6,$F6,$A9 ; ?

; $F0=x and $F1=y. OR one dot into HGR via $FE/FF, leaving the phase bit intact.
plot_dot:
        ldy $F1
        lda $473C,y
        sta $FE
        lda $47FC,y
        sta $FF
        ldx $F0
        ldy $48B8,x
        lda $49D7,x
        ora ($FE),y
        sta ($FE),y
        rts

; row table prefix, HGR scanline addresses, dot byte offsets and bit masks
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $80, $80, $80, $80, $80, $80, $80, $80, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $80, $80, $80, $80, $80, $80, $80, $80  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $80, $80, $80, $80  ;   ............
        .byte $80, $80, $80, $80, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $80, $80, $80, $80, $80, $80, $80, $80, $28, $28, $28, $28  ;   ........((((
        .byte $28, $28, $28, $28, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8  ;   ((((((((((((
        .byte $28, $28, $28, $28, $28, $28, $28, $28, $A8, $A8, $A8, $A8  ;   ((((((((((((
        .byte $A8, $A8, $A8, $A8, $28, $28, $28, $28, $28, $28, $28, $28  ;   ((((((((((((
        .byte $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $28, $28, $28, $28  ;   ((((((((((((
        .byte $28, $28, $28, $28, $A8, $A8, $A8, $A8, $A8, $A8, $A8, $A8  ;   ((((((((((((
        .byte $50, $50, $50, $50, $50, $50, $50, $50, $D0, $D0, $D0, $D0  ;   PPPPPPPPPPPP
        .byte $D0, $D0, $D0, $D0, $50, $50, $50, $50, $50, $50, $50, $50  ;   PPPPPPPPPPPP
        .byte $D0, $D0, $D0, $D0, $D0, $D0, $D0, $D0, $50, $50, $50, $50  ;   PPPPPPPPPPPP
        .byte $50, $50, $50, $50, $D0, $D0, $D0, $D0, $D0, $D0, $D0, $D0  ;   PPPPPPPPPPPP
        .byte $50, $50, $50, $50, $50, $50, $50, $50, $D0, $D0, $D0, $D0  ;   PPPPPPPPPPPP
        .byte $D0, $D0, $D0, $D0, $20, $24, $28, $2C, $30, $34, $38, $3C  ;   PPPP $(,048<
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
        .byte $20, $24, $28, $2C, $30, $34, $38, $3C, $20, $24, $28, $2C  ;    $(,048< $(,
        .byte $30, $34, $38, $3C, $21, $25, $29, $2D, $31, $35, $39, $3D  ;   048<!%)-159=
        .byte $21, $25, $29, $2D, $31, $35, $39, $3D, $22, $26, $2A, $2E  ;   !%)-159="&*.
        .byte $32, $36, $3A, $3E, $22, $26, $2A, $2E, $32, $36, $3A, $3E  ;   26:>"&*.26:>
        .byte $23, $27, $2B, $2F, $33, $37, $3B, $3F, $23, $27, $2B, $2F  ;   #'+/37;?#'+/
        .byte $33, $37, $3B, $3F, $00, $00, $00, $00, $00, $00, $00, $01  ;   37;?........
        .byte $01, $01, $01, $01, $01, $01, $02, $02, $02, $02, $02, $02  ;   ............
        .byte $02, $03, $03, $03, $03, $03, $03, $03, $04, $04, $04, $04  ;   ............
        .byte $04, $04, $04, $05, $05, $05, $05, $05, $05, $05, $06, $06  ;   ............
        .byte $06, $06, $06, $06, $06, $07, $07, $07, $07, $07, $07, $07  ;   ............
        .byte $08, $08, $08, $08, $08, $08, $08, $09, $09, $09, $09, $09  ;   ............
        .byte $09, $09, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0B, $0B, $0B  ;   ............
        .byte $0B, $0B, $0B, $0B, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0D  ;   ............
        .byte $0D, $0D, $0D, $0D, $0D, $0D, $0E, $0E, $0E, $0E, $0E, $0E  ;   ............
        .byte $0E, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $10, $10, $10, $10  ;   ............
        .byte $10, $10, $10, $11, $11, $11, $11, $11, $11, $11, $12, $12  ;   ............
        .byte $12, $12, $12, $12, $12, $13, $13, $13, $13, $13, $13, $13  ;   ............
        .byte $14, $14, $14, $14, $14, $14, $14, $15, $15, $15, $15, $15  ;   ............
        .byte $15, $15, $16, $16, $16, $16, $16, $16, $16, $17, $17, $17  ;   ............
        .byte $17, $17, $17, $17, $18, $18, $18, $18, $18, $18, $18, $19  ;   ............
        .byte $19, $19, $19, $19, $19, $19, $1A, $1A, $1A, $1A, $1A, $1A  ;   ............
        .byte $1A, $1B, $1B, $1B, $1B, $1B, $1B, $1B, $1C, $1C, $1C, $1C  ;   ............
        .byte $1C, $1C, $1C, $1D, $1D, $1D, $1D, $1D, $1D, $1D, $1E, $1E  ;   ............
        .byte $1E, $1E, $1E, $1E, $1E, $1F, $1F, $1F, $1F, $1F, $1F, $1F  ;   ............
        .byte $20, $20, $20, $20, $20, $20, $20, $21, $21, $21, $21, $21  ;          !!!!!
        .byte $21, $21, $22, $22, $22, $22, $22, $22, $22, $23, $23, $23  ;   !!"""""""###
        .byte $23, $23, $23, $23, $24, $24, $24, $24, $24, $24, $24, $25  ;   ####$$$$$$$%
        .byte $25, $25, $25, $25, $25, $25, $26, $26, $26, $26, $26, $26  ;   %%%%%%&&&&&&
        .byte $26, $27, $27, $27, $27, $27, $27, $27, $28, $28, $28, $28  ;   &'''''''((((
        .byte $28, $28, $28, $01, $02, $04, $08, $10, $20, $40, $01, $02  ;   (((..... @..
        .byte $04, $08, $10, $20, $40, $01, $02, $04, $08, $10, $20, $40  ;   ... @..... @
        .byte $01, $02, $04, $08, $10, $20, $40, $01, $02, $04, $08, $10  ;   ..... @.....
        .byte $20, $40, $01, $02, $04, $08, $10, $20, $40, $01, $02, $04  ;    @..... @...
        .byte $08, $10, $20, $40, $01, $02, $04, $08, $10, $20, $40, $01  ;   .. @..... @.
        .byte $02, $04, $08, $10, $20, $40, $01, $02, $04, $08, $10, $20  ;   .... @.....
        .byte $40, $01, $02, $04, $08, $10, $20, $40, $01, $02, $04, $08  ;   @..... @....
        .byte $10, $20, $40, $01, $02, $04, $08, $10, $20, $40, $01, $02  ;   . @..... @..
        .byte $04, $08, $10, $20, $40, $01, $02, $04, $08, $10, $20, $40  ;   ... @..... @
        .byte $01, $02, $04, $08, $10, $20, $40, $01, $02, $04, $08, $10  ;   ..... @.....
        .byte $20, $40, $01, $02, $04, $08, $10, $20, $40, $01, $02, $04  ;    @..... @...
        .byte $08, $10, $20, $40, $01, $02, $04, $08, $10, $20, $40, $01  ;   .. @..... @.
        .byte $02, $04, $08, $10, $20, $40, $01, $02, $04, $08, $10, $20  ;   .... @.....
        .byte $40, $01, $02, $04, $08, $10, $20, $40, $01, $02, $04, $08  ;   @..... @....
        .byte $10, $20, $40, $01, $02, $04, $08, $10, $20, $40, $01, $02  ;   . @..... @..
        .byte $04, $08, $10, $20, $40, $01, $02, $04, $08, $10, $20, $40  ;   ... @..... @
        .byte $01, $02, $04, $08, $10, $20, $40, $01, $02, $04, $08, $10  ;   ..... @.....
        .byte $20, $40, $01, $02, $04, $08, $10, $20, $40, $01, $02, $04  ;    @..... @...
        .byte $08, $10, $20, $40, $01, $02, $04, $08, $10, $20, $40, $01  ;   .. @..... @.
        .byte $02, $04, $08, $10, $20, $40, $01, $02, $04, $08, $10, $20  ;   .... @.....
        .byte $40, $01, $02, $04, $08, $10, $20, $40, $01, $02, $04, $08  ;   @..... @....
        .byte $10, $20, $40, $01, $02, $04, $08, $10, $20, $40, $01, $02  ;   . @..... @..
        .byte $04, $08, $10, $20, $40, $01, $02, $04, $08, $10, $20, $40  ;   ... @..... @
        .byte $01, $02, $04, $08, $10, $20, $40  ;   ..... @
