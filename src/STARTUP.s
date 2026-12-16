; STARTUP | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
keyboard             = $C000
strobe               = $C010
home                 = $FC58
cout                 = $FDED

.org $0800

copy_entry:
        jmp copy_menu

; Blink by reversing the cell while incrementing $DE/DF. Return a high-bit key and clear strobe.
wait_key:
        bit strobe

L0806:
        bit keyboard
        bpl L0806
        bit strobe
        rts

print_message:
        pla
        sta $0820
        pla
        sta $0821

L0817:
        inc $0820
        bne L081F
        inc $0821

L081F:
        lda $FFFF
        beq L082A
        jsr cout
        jmp L0817

L082A:
        lda $0821
        pha
        lda $0820
        pha
        rts

ask_master:
        jsr home
        lda #$0C
        sta $25
        jsr $FBC1
        lda #$05
        sta $24
        jsr print_message
        high_text "INSERT ULTIMA II OR ULTIMA III"
        .byte $8D,$00
        lda #$02
        sta $24
        jsr print_message
        high_text "PLAYER MASTER DISK AND PRESS A KEY"
        .byte $00
        jsr wait_key
        jsr home
        rts

L0895:
        lda #$14
        sta $25
        jsr $FBC1
        lda #$0C
        sta $24
        jsr print_message
        high_text "*** READING ***"
        .byte $00
        rts

ask_target:
        jsr home
        lda #$0C
        sta $25
        jsr $FBC1
        lda #$03
        sta $24
        jsr print_message
        high_text "INSERT TARGET DISK AND PRESS A KEY"
        .byte $00
        jsr wait_key
        jsr home
        rts

L08EF:
        lda #$14
        sta $25
        jsr $FBC1
        lda #$0C
        sta $24
        jsr print_message
        high_text "*** WRITING ***"
        .byte $00
        rts

L090E:
        jsr L0895
        lda #$00
        sta $00
        sta $01
        bit $C08B
        bit $C08B
        jsr $D024
        .word $0000 ; pointer to block number in $00/01
        bit $C081
        bit $C081
        bcc L092F
        jsr home
        sec
        rts

L092F:
        jsr home
        lda #$0C
        sta $25
        jsr $FBC1
        lda #$01
        sta $24
        jsr print_message
        .byte $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0  ; inline
        high_text "*** WARNING ***"
        .byte $8D,$8D,$8D
        high_text "        THIS DISK IS NOT BLANK!"
        .byte $8D
        high_text "        ARE YOU SURE YOU WANT TO"
        .byte $8D
        high_text "        PROCEED? (Y/N) "
        .byte $00
        bit strobe

L09BA:
        jsr $FD0C
        cmp #$D9
        beq L09D2
        cmp #$F9
        beq L09D2
        cmp #$CE
        beq L09CD
        cmp #$EE
        bne L09BA

L09CD:
        jsr home
        clc
        rts

L09D2:
        jsr home
        sec
        rts

L09D7:
        jsr L09FE
        bit $C08B
        bit $C08B
        lda $06
        sta $D5ED
        lda #$04
        sta $D5F6

L09EA:
        jsr $D598
        bcs L09EA
        lda #$01
        sta $D5F6
        bit $C081
        bit $C081
        jsr home
        rts

L09FE:
        lda #$14
        sta $25
        jsr $FBC1
        lda #$0A
        sta $24
        jsr print_message
        high_text "*** INITIALIZING ***"
        .byte $00
        rts

L0A22:
        jsr home
        lda #$0C
        sta $25
        jsr $FBC1
        lda #$01
        sta $24
        jsr print_message
        .byte $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0  ; inline
        high_text " *** DONE ***"
        .byte $8D,$8D,$8D
        high_text "    YOU MAY NOW BOOT THE GAME DISK"
        .byte $8D
        high_text "       OR PRESS ANY KEY TO MAKE"
        .byte $8D
        high_text " "
        .byte $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0, $A0  ; inline
        high_text "ANOTHER COPY"
        .byte $00
        jsr wait_key
        rts

; Read using the service in language-card RAM. Restore ROM after each transfer.
read_batch:
        clc
        adc #$53
        sta $00
        lda #$00
        adc #$00
        sta $01
        lda #$00
        sta $04
        lda #$18
        sta $05
        jsr L0895
        lda #$54
        sta $02

L0ACA:
        lda $01
        beq L0AD4
        lda $00
        cmp #$18
        bcs L0B0E

L0AD4:
        bit $C08B
        bit $C08B
        jsr $D024
        .word $0000 ; pointer to block number in $00/01
        bit $C081
        bit $C081
        bcs L0AD4
        bit $C08B
        bit $C08B
        lda $D5F8
        sta $06
        ldy #$00

L0AF4:
        lda $D600,y
        sta ($04),y
        iny
        bne L0AF4
        inc $05

L0AFE:
        lda $D700,y
        sta ($04),y
        iny
        bne L0AFE
        inc $05
        bit $C081
        bit $C081

L0B0E:
        lda $00
        bne L0B14
        dec $01

L0B14:
        dec $00
        dec $02
        bne L0ACA
        rts

; Reverse the transfer for the target. This path is deliberately excluded from boot tests.
write_batch:
        clc
        adc #$53
        sta $00
        lda #$00
        adc #$00
        sta $01
        lda #$00
        sta $04
        lda #$18
        sta $05
        jsr L08EF
        lda #$54
        sta $02

L0B35:
        lda $01
        beq L0B3F
        lda $00
        cmp #$18
        bcs L0B6E

L0B3F:
        bit $C08B
        bit $C08B
        ldy #$00

L0B47:
        lda ($04),y
        sta $D600,y
        iny
        bne L0B47
        inc $05

L0B51:
        lda ($04),y
        sta $D700,y
        iny
        bne L0B51
        inc $05

L0B5B:
        bit $C08B
        bit $C08B
        jsr $D027
        .word $0000 ; pointer to block number in $00/01
        bit $C081
        bit $C081
        bcs L0B5B

L0B6E:
        lda $00
        bne L0B74
        dec $01

L0B74:
        dec $00
        dec $02
        bne L0B35
        rts

; Independent scenario copier on GALACTIC. Switch out language-card RAM before calling ROM.
copy_menu:
        cld
        cli
        ldx #$FF
        txs
        bit $C081
        bit $C081
        lda #$59
        sta $03F2
        lda #$FF
        sta $03F3
        lda #$5A
        sta $03F4
        jsr $FB2F
        jsr home
        jsr $FE80
        ldx #$28

L0BA0:
        lda #$A0
        jsr cout
        dex
        bne L0BA0
        ldy #$16

L0BAA:
        lda #$00
        sta $24
        lda #$A0
        jsr cout
        lda #$27
        sta $24
        lda #$A0
        jsr cout
        dey
        bne L0BAA
        ldx #$27

L0BC1:
        lda #$A0
        jsr cout
        dex
        bne L0BC1
        lda #$20
        ldy #$27
        sta ($28),y
        jsr $FE84
        lda #$03
        sta $25
        jsr $FBC1
        lda #$04
        sta $24
        jsr print_message
        high_text "ULTIMA II/III SCENARIO DISK COPY"
        .byte $8D,$8D,$00
        lda #$07
        sta $24
        jsr print_message
        high_text "COPYRIGHT (C) 1989 ORIGIN"
        .byte $00
        lda #$07
        sta $22
        lda #$16
        sta $23
        lda #$26
        sta $21
        lda #$01
        sta $20

L0C34:
        jsr home
        jsr print_message
        .byte $8D,$8D
        high_text "   THIS PROGRAM MAY BE USED TO COPY "
        .byte $8D
        high_text "     THE ULTIMA II AND ULTIMA III"
        .byte $8D
        high_text "         PLAYER MASTER DISKS."
        .byte $8D,$8D,$8D
        high_text "    PRESS ANY KEY TO BEGIN COPYING"
        .byte $00
        jsr wait_key
        jsr ask_master
        lda #$00
        jsr read_batch

L0CD1:
        jsr ask_target
        jsr L090E
        bcc L0CD1
        jsr L09D7
        lda #$00
        jsr write_batch
        jsr ask_master
        lda #$54
        jsr read_batch
        jsr ask_target
        lda #$54
        jsr write_batch
        jsr ask_master
        lda #$A8
        jsr read_batch
        jsr ask_target
        lda #$A8
        jsr write_batch
        jsr ask_master
        lda #$FC
        jsr read_batch
        jsr ask_target
        lda #$FC
        jsr write_batch
        jsr L0A22
        jmp L0C34
