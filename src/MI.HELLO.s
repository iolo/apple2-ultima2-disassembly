; MI.HELLO | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
clear_window         = $9706
read_key             = $970C
put_char             = $9712
poll_key             = $9724
load_at              = $B706
chain                = $B70C
strobe               = $C010
speaker              = $C030
graphics             = $C050
page_one             = $C054
hires                = $C057

delay                = $9709
init_screen          = $971B
save_speed           = $971E
restore_speed        = $9721
.org $6000

; Load the font above the update overlay, then install the BIOS before any graphics calls.
intro:
        cli
        ldx #$FF
        txs
        lda #$FF
        sta $B73C
        jsr load_at
        .word $AB00
        .byte "HTXT",0
        jsr load_at
        .word $9700
        .byte "BIOS.SUBS",0
        jsr init_screen
        ldx #$10
        ldy #$0C
        jsr title_position
        jsr title_text
        high_text "Ultima ]["
        .byte $8D,$00
        jsr load_at
        .word $903C
        .byte "TABLES.903C.OBJ",0
        jsr poll_key
        cmp #$D0
        bne load_title_runs
        ldx #$0D
        ldy #$0C
        jsr title_position
        jsr title_text
        high_text "Play Ultima ]["
        .byte $8D,$00
        jmp play

load_title_runs:
        jsr load_at
        .word $1000
        .byte "UL",0
        jsr load_at
        .word $1A40
        .byte "II",0
        jsr load_at
        .word $8000
        .byte "FL",0
        jsr load_at
        .word $8C00
        .byte "WII",0
        lda #$00
        sta $6840

L6099:
        jsr clear_window
        jsr poll_key
        cmp #$9B
        bne L60A6
        jmp menu

L60A6:
        lda #$11
        sta $DE
        lda #$27
        sta $DF
        ldx #$0D
        ldy #$0A
        jsr title_position
        jsr title_text
        high_text "Origin Systems"
        .byte $00
        ldx #$0C
        ldy #$0C
        jsr title_position
        jsr title_text
        high_text "proudly presents"
        .byte $8D,$00
        lda #$EF
        sta $FC
        lda #$50
        sta $FD
        jsr sweep
        jsr poll_key
        cmp #$9B
        bne L60F8
        jmp menu

L60F8:
        jsr clear_window
        ldx #$10
        ldy #$08
        jsr title_position
        jsr title_text
        high_text "Part "
        .byte $5D,$5B,$00
        ldx #$09
        ldy #$0A
        jsr title_position
        jsr title_text
        high_text "of the #1 best-selling"
        .byte $00
        ldx #$07
        ldy #$0C
        jsr title_position
        jsr title_text
        high_text "fantasy role-playing game"
        .byte $00
        ldx #$0C
        ldy #$0E
        jsr title_position
        jsr title_text
        high_text "by Lord British"
        .byte $8D,$00
        lda #$DF
        sta $FC
        lda #$58
        sta $FD
        jsr sweep
        jsr poll_key
        cmp #$9B
        bne L6182
        jmp menu

L6182:
        jsr L721B
        jsr erase_hgr
        jsr toggle_ul
        bit page_one
        lda #$CF
        sta $FC
        lda #$60
        sta $FD
        jsr sweep
        jsr poll_key
        cmp #$9B
        bne L61A3
        jmp menu

L61A3:
        lda #$20
        sta $FD
        lda #$40
        sta $FB
        lda #$00
        sta $FC
        sta $FA
        ldy #$00

L61B3:
        lda ($FC),y
        sta ($FA),y
        inc $FC
        inc $FA
        bne L61B3
        inc $FD
        inc $FB
        lda $FD
        cmp #$40
        bcc L61B3
        lda hires
        lda $C052
        lda graphics
        jsr save_speed
        jsr animate_logo
        jsr restore_speed
        jsr poll_key
        cmp #$9B
        bne L61E3
        jmp menu

L61E3:
        jsr toggle_fl
        jsr save_speed
        ldy #$FF

L61EB:
        ldx #$FF

L61ED:
        stx $F0
        jsr title_random
        cmp #$20
        bcs L61F9
        bit speaker

L61F9:
        ldx $F0
        dex
        bne L61ED
        dey
        bne L61EB
        jsr restore_speed
        jsr toggle_ii
        jsr toggle_fl
        lda #$0A
        sta $F0

L620E:
        lda #$FF
        jsr delay
        lda #$FF
        jsr delay
        lda #$FF
        jsr delay
        lda #$FF
        jsr delay
        lda #$FF
        jsr delay
        jsr toggle_wii
        lda #$40
        jsr delay
        jsr toggle_wii
        dec $F0
        bne L620E
        lda $6840
        beq menu
        jsr poll_key
        cmp #$9B
        beq menu
        jmp demo

; ESC during the demonstration lands here. D repeats it, C chains CREATE and P loads play modules.
menu:
        jsr L721B
        jsr clear_window
        bit strobe
        lda #$0F
        sta $24
        jsr title_text
        high_text "Ultima ]["
        .byte $8A,$8A,$00
        lda #$10
        sta $24
        jsr title_text
        high_text "Revenge"
        .byte $8A,$8A,$00
        lda #$10
        sta $24
        jsr title_text
        high_text "of  the"
        .byte $8A,$8A,$00
        lda #$0E
        sta $24
        jsr title_text
        high_text "Enchantress"
        .byte $00
        lda #$15
        sta $25
        lda #$05
        sta $24
        jsr title_text
        .byte $8A
        high_text "(C)-1982,1989 by Lord British"
        .byte $00
        lda #$0B
        sta $24
        jsr title_text
        .byte $8A
        high_text "and Origin Systems"
        .byte $00
        lda #$0A
        sta $25
        lda #$05
        sta $24
        jsr title_text
        .byte $8A
        high_text "Type -"
        .byte $00
        lda #$06
        sta $24
        jsr title_text
        .byte $8A,$8A
        high_text "'D' - For a Demonstration"
        .byte $00
        lda #$06
        sta $24
        jsr title_text
        .byte $8A,$8A
        high_text "'P' - Play a game of Ultima ]["
        .byte $00
        lda #$06
        sta $24
        jsr title_text
        .byte $8A,$8A
        high_text "'C' - Create a new character"
        .byte $00
        lda #$05
        sta $24
        jsr title_text
        .byte $8A,$8A
        high_text "Choice:"
        .byte $00
        bit page_one
        ldx #$30

L6375:
        jsr poll_key
        bpl L6375
        jsr put_char
        cmp #$C4
        bne L6384
        jmp demo

L6384:
        cmp #$D0
        beq play
        cmp #$C3
        beq create
        jmp menu

create:
        jsr chain
        .byte "CREATE",0

; Install the shared routines before chaining the game over this intro at $5000.
play:
        jsr load_at
        .word $4000
        .byte "STD.SUBS.OBJ",0
        jsr load_at
        .word $8900
        .byte "DNGDRAW.OBJ",0
        jsr load_at
        .word $A900
        .byte "UPDATE.OBJ",0
        jsr load_at
        .word $0800
        .byte "SHAPES",0
        jsr chain
        .byte "ULTIMA.II.OBJ",0

demo:
        jsr clear_window
        lda #$01
        sta $6840
        ldx #$10
        ldy #$0C
        jsr title_position
        jsr title_text
        high_text "Ultima ]["
        .byte $8D,$00
        jsr L721B
        jsr load_at
        .word $2000
        .byte "PIC.OUT",0
        jsr load_at
        .word $2000
        .byte "PIC.OUT",0
        jsr load_at
        .word $2000
        .byte "PIC.OUT",0
        lda #$15
        sta $25
        lda #$00
        sta $24
        jsr title_text
        high_text "        Battle Strange Creatures"
        .byte $8D
        high_text "      Across the Face of the Earth"
        .byte $8D,$00
        bit page_one
        jsr poll_key
        cmp #$9B
        bne L648D
        jmp menu

L648D:
        jsr L721B
        jsr load_at
        .word $2000
        .byte "PIC.TWN",0
        jsr load_at
        .word $2000
        .byte "PIC.TWN",0
        jsr load_at
        .word $2000
        .byte "PIC.TWN",0
        lda #$15
        sta $25
        lda #$00
        sta $24
        jsr title_text
        high_text "   Search for Clues in Careless Words"
        .byte $8D
        high_text "        Spoken at the Local Pub"
        .byte $8D,$00
        bit page_one
        jsr poll_key
        cmp #$9B
        bne L6516
        jmp menu

L6516:
        jsr L721B
        jsr load_at
        .word $2000
        .byte "PIC.CAS",0
        jsr load_at
        .word $2000
        .byte "PIC.CAS",0
        jsr load_at
        .word $2000
        .byte "PIC.CAS",0
        lda #$15
        sta $25
        lda #$00
        sta $24
        jsr title_text
        high_text "        Plead with Medieval Kings"
        .byte $8D
        high_text "             for Assistance"
        .byte $8D,$00
        bit page_one
        jsr poll_key
        cmp #$9B
        bne L6597
        jmp menu

L6597:
        jsr L721B
        jsr load_at
        .word $2000
        .byte "PIC.DNG",0
        jsr load_at
        .word $2000
        .byte "PIC.DNG",0
        jsr load_at
        .word $2000
        .byte "PIC.DNG",0
        lda #$15
        sta $25
        lda #$00
        sta $24
        jsr title_text
        high_text "   Traverse Deep Dark Deadly Dungeons"
        .byte $8D
        high_text "       and Tall Terrifying Towers"
        .byte $8D
        .byte $00
        bit page_one
        jsr poll_key
        cmp #$9B
        bne L6622
        jmp menu

L6622:
        jsr L721B
        jsr load_at
        .word $2000
        .byte "PIC.SPA",0
        jsr load_at
        .word $2000
        .byte "PIC.SPA",0
        jsr load_at
        .word $2000
        .byte "PIC.SPA",0
        lda #$15
        sta $25
        lda #$00
        sta $24
        jsr title_text
        high_text "      Travel Throughout the Galaxy"
        .byte $8D
        high_text "   to the Planets of Our Solar System"
        .byte $8D,$00
        bit page_one
        jsr poll_key
        cmp #$9B
        bne L66AE
        jmp menu

L66AE:
        jsr L721B
        jsr load_at
        .word $2000
        .byte "PIC.MIN",0
        jsr load_at
        .word $2000
        .byte "PIC.MIN",0
        jsr load_at
        .word $2000
        .byte "PIC.MIN",0
        lda #$15
        sta $25
        lda #$00
        sta $24
        jsr title_text
        high_text "   And Conquer Time Itself to Battle"
        .byte $8D
        high_text "        Minax the Enchantress!"
        .byte $8D,$00
        bit page_one
        ldy #$20

L672D:
        lda #$FF
        jsr delay
        dey
        bne L672D
        jmp L6099

title_text:
        pla
        sta $FE
        pla
        sta $FF
        ldy #$00

L6740:
        inc $FE
        bne L6746
        inc $FF

L6746:
        lda ($FE),y
        beq L6752
        ora #$80
        jsr put_char
        jmp L6740

L6752:
        lda $FF
        pha
        lda $FE
        pha
        rts

erase_hgr:
        lda #$20
        sta $FD
        lda #$00
        sta $FC
        tay

L6762:
        sta ($FC),y
        iny
        bne L6762
        inc $FD
        ldx $FD
        cpx #$40
        bcc L6762
        rts

L6770:
        jsr read_key
        cmp #$B0
        bcc L6770
        cmp #$BA
        bcs L6770
        jsr put_char
        sec
        sbc #$B0
        asl a
        asl a
        asl a
        asl a
        sta $FC

L6787:
        jsr read_key
        cmp #$88
        bne L6794
        jsr put_char
        jmp L6770

L6794:
        cmp #$B0
        bcc L6787
        cmp #$BA
        bcs L6787
        jsr put_char
        sec
        sbc #$B0
        clc
        adc $FC
        sta $FC

L67A7:
        jsr read_key
        cmp #$88
        bne L67B7
        jsr put_char
        jsr put_char
        jmp L6770

L67B7:
        cmp #$8D
        bne L67A7
        lda $FC
        rts

title_position:
        stx $24
        sty $25
        jsr $9703
        rts

title_random:
        lda $DE
        adc $DF
        ldx $DF
        stx $DE
        sta $DF
        rts

sweep:
        jsr save_speed
        lda $FC
        sta $683B
        lda #$01
        sta $683A

L67DE:
        lda $FD

L67E0:
        pha
        ldx $683B

L67E4:
        dex
        bne L67E4
        bit speaker
        ldx $683A

L67ED:
        dex
        bne L67ED
        bit speaker
        pla
        tax
        dex
        txa
        bne L67E0
        lda $683A
        clc
        adc #$01
        cmp #$1B
        beq L680C
        sta $683A
        dec $683B
        jmp L67DE

L680C:
        lda $FD

L680E:
        pha
        ldx $683B

L6812:
        dex
        bne L6812
        bit speaker
        ldx $683A

L681B:
        dex
        bne L681B
        bit speaker
        pla
        tax
        dex
        txa
        bne L680E
        lda $683A
        sec
        sbc #$01
        cmp #$01
        beq L683C
        sta $683A
        inc $683B
        jmp L680C

; sweep delay counters
        .byte $35, $32  ;   52

L683C:
        jsr restore_speed
        rts

; demo mode flag
        .byte $00  ;   .

; Alternate visible pages via $C054,X. Repeating the XOR pass erases the old position.
animate_logo:
        lda #$00
        sta $0F
        lda #$00
        sta $00
        lda #$00
        sta $01
        lda #$01
        sta $02
        sta $10
        jsr draw_logo
        lda $0F
        eor #$01
        sta $0F
        lda $10
        clc
        adc #$02
        sta $11

L6863:
        lda $11
        sta $02
        jsr draw_logo
        ldx $0F
        lda page_one,x
        lda $0F
        eor #$01
        sta $0F
        lda $10
        sta $02
        lda $11
        sta $10
        jsr draw_logo
        lda $02
        clc
        adc #$02
        cmp #$6C
        bcc L688A
        rts

L688A:
        sta $11
        jmp L6863

; $02 is the first destination line. $0F selects page, $05/06 advances through $6908.
; Skip zero pixels and preserve source phase where bit 7 is set. Save A/X/Y in $0B..0D.
draw_logo:
        sta $0B
        stx $0C
        sty $0D
        lda $02
        pha
        ldy #$00
        sty $0A
        lda #$08
        sta $05
        lda #$69
        sta $06
        ldx #$6C
        stx $08

L68A8:
        ldy $02
        cpy #$FF
        beq L68FE
        lda $927D,y
        sta $03
        lda $933D,y
        sta $04
        lda $0F
        beq L68C2
        lda $04
        eor #$60
        sta $04

L68C2:
        ldx #$13
        stx $09
        ldx #$00
        ldy $0A

L68CA:
        lda ($05,x)
        beq L68ED
        bmi L68E7
        eor ($03),y
        and #$7F
        sta ($03),y
        stx $F0
        jsr title_random
        cmp #$04
        bcs L68E2
        bit speaker

L68E2:
        ldx $F0
        jmp L68ED

L68E7:
        eor ($03),y
        ora #$80
        sta ($03),y

L68ED:
        iny
        inc $05
        bne L68F4
        inc $06

L68F4:
        dec $09
        bpl L68CA
        dec $02
        dec $08
        bne L68A8

L68FE:
        pla
        sta $02
        lda $0B
        ldx $0C
        ldy $0D
        rts

; 108 rows of 20 packed bytes for draw_logo, bottom up
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $20, $55, $2A, $05  ;   ........ U*.
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $40, $2A, $55, $2A, $55, $0A, $00, $00, $00  ;   ...@*U*U....
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $50, $2A, $51  ;   .........P*Q
        .byte $2A, $55, $2A, $55, $2A, $55, $2A, $01, $00, $00, $00, $00  ;   *U*U*U*.....
        .byte $00, $00, $00, $00, $2A, $55, $2A, $54, $2A, $55, $2A, $55  ;   ....*U*T*U*U
        .byte $2A, $55, $2A, $15, $00, $00, $00, $00, $00, $00, $00, $50  ;   *U*........P
        .byte $2A, $55, $0A, $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55  ;   *U.U*U*U*U*U
        .byte $00, $00, $00, $00, $00, $00, $20, $55, $2A, $55, $22, $55  ;   ...... U*U"U
        .byte $0A, $00, $00, $00, $00, $00, $20, $55, $00, $00, $00, $00  ;   ...... U....
        .byte $00, $40, $2A, $55, $2A, $55, $28, $01, $20, $55, $2A, $55  ;   .@*U*U(. U*U
        .byte $2A, $55, $02, $54, $02, $00, $00, $00, $00, $54, $2A, $55  ;   *U.T.....T*U
        .byte $2A, $15, $00, $54, $2A, $55, $2A, $55, $2A, $55, $2A, $01  ;   *..T*U*U*U*.
        .byte $0A, $00, $00, $00, $20, $55, $2A, $55, $2A, $45, $2A, $55  ;   .... U*U*E*U
        .byte $2A, $55, $2A, $55, $2A, $55, $2A, $15, $0A, $00, $00, $00  ;   *U*U*U*.....
        .byte $28, $55, $2A, $55, $2A, $51, $2A, $55, $2A, $55, $2A, $55  ;   (U*U*Q*U*U*U
        .byte $2A, $55, $2A, $55, $28, $00, $00, $00, $2A, $55, $2A, $05  ;   *U*U(...*U*.
        .byte $00, $54, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A, $55  ;   .T*U*U*U*U*U
        .byte $28, $00, $00, $00, $2A, $55, $02, $00, $00, $55, $2A, $55  ;   (...*U...U*U
        .byte $2A, $55, $2A, $55, $2A, $55, $2A, $55, $22, $01, $00, $00  ;   *U*U*U*U"...
        .byte $2A, $01, $00, $00, $00, $55, $2A, $55, $2A, $55, $2A, $55  ;   *....U*U*U*U
        .byte $2A, $55, $2A, $40, $22, $01, $00, $00, $02, $00, $00, $00  ;   *U*@".......
        .byte $20, $55, $2A, $05, $00, $55, $2A, $55, $2A, $55, $2A, $40  ;    U*..U*U*U*@
        .byte $22, $05, $00, $00, $00, $00, $00, $00, $28, $55, $2A, $41  ;   ".......(U*A
        .byte $03, $50, $2A, $15, $00, $50, $2A, $00, $0A, $05, $00, $00  ;   .P*..P*.....
        .byte $00, $00, $00, $00, $2A, $55, $2A, $78, $43, $43, $02, $40  ;   ....*U*xCC.@
        .byte $2A, $45, $2A, $01, $0A, $05, $00, $00, $00, $00, $00, $00  ;   *E*.........
        .byte $2A, $55, $2A, $78, $43, $43, $2A, $55, $2A, $15, $2A, $15  ;   *U*xCC*U*.*.
        .byte $2A, $04, $00, $00, $00, $00, $00, $40, $2A, $05, $2A, $78  ;   *......@*.*x
        .byte $43, $43, $2A, $55, $2A, $55, $2A, $15, $28, $04, $00, $00  ;   CC*U*U*.(...
        .byte $00, $00, $00, $50, $2A, $45, $28, $79, $43, $51, $2A, $55  ;   ...P*E(yCQ*U
        .byte $2A, $55, $2A, $55, $28, $05, $00, $00, $00, $00, $00, $00  ;   *U*U(.......
        .byte $00, $40, $22, $61, $03, $54, $2A, $55, $2A, $55, $2A, $55  ;   .@"a.T*U*U*U
        .byte $28, $05, $00, $00, $00, $00, $28, $55, $2A, $45, $0A, $05  ;   (.....(U*E..
        .byte $00, $55, $2A, $55, $2A, $55, $2A, $55, $28, $05, $00, $00  ;   .U*U*U*U(...
        .byte $00, $50, $2A, $55, $2A, $45, $2A, $54, $2A, $55, $2A, $55  ;   .P*U*E*T*U*U
        .byte $2A, $55, $2A, $15, $28, $01, $00, $00, $00, $55, $2A, $55  ;   *U*.(....U*U
        .byte $2A, $45, $2A, $55, $2A, $55, $2A, $55, $2A, $55, $2A, $01  ;   *E*U*U*U*U*.
        .byte $00, $00, $00, $00, $28, $55, $2A, $55, $2A, $01, $2A, $55  ;   ....(U*U*.*U
        .byte $2A, $55, $2A, $15, $00, $00, $00, $00, $00, $00, $00, $00  ;   *U*.........
        .byte $2A, $55, $2A, $55, $2A, $54, $28, $55, $2A, $55, $2A, $01  ;   *U*U*T(U*U*.
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $54, $28, $55, $2A, $55, $0A, $00, $00, $00, $00, $00  ;   *T(U*U......
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $0A, $55, $28, $55  ;   ....*U*U.U(U
        .byte $2A, $55, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *U..........
        .byte $2A, $55, $2A, $55, $08, $55, $28, $55, $2A, $15, $00, $00  ;   *U*U.U(U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $0A, $55, $28, $55, $2A, $00, $00, $00, $00, $00, $00, $00  ;   .U(U*.......
        .byte $00, $00, $00, $00, $00, $00, $2A, $15, $0A, $55, $28, $55  ;   ......*..U(U
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $2A, $45, $0A, $55, $28, $55, $00, $00, $00, $00  ;   ..*E.U(U....
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $40, $2A, $45  ;   .........@*E
        .byte $0A, $55, $28, $05, $00, $00, $00, $00, $00, $00, $00, $00  ;   .U(.........
        .byte $00, $00, $00, $00, $00, $40, $2A, $45, $0A, $55, $28, $01  ;   .....@*E.U(.
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $50, $2A, $45, $0A, $15, $0A, $01, $00, $00, $00, $00  ;   .P*E........
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $50, $2A, $55  ;   .........P*U
        .byte $2A, $44, $02, $04, $00, $00, $00, $00, $00, $00, $00, $00  ;   *D..........
        .byte $00, $00, $00, $00, $00, $54, $2A, $55, $2A, $40, $00, $04  ;   .....T*U*@..
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $54, $2A, $55, $2A, $55, $00, $10, $00, $00, $00, $00  ;   .T*U*U......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $55, $2A, $55  ;   .........U*U
        .byte $2A, $55, $54, $10, $00, $00, $00, $00, $00, $00, $00, $00  ;   *UT.........
        .byte $00, $00, $00, $00, $00, $55, $2A, $55, $2A, $55, $50, $2A  ;   .....U*U*UP*
        .byte $05, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $20, $55, $2A, $55, $2A, $55, $52, $2A, $55, $00, $00, $00  ;    U*U*UR*U...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $20, $55, $2A, $55  ;   ........ U*U
        .byte $2A, $55, $52, $2A, $55, $02, $00, $00, $00, $00, $00, $00  ;   *UR*U.......
        .byte $00, $00, $00, $00, $28, $55, $2A, $55, $2A, $55, $4A, $2A  ;   ....(U*U*UJ*
        .byte $55, $2A, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   U*..........
        .byte $28, $55, $2A, $55, $2A, $55, $4A, $2A, $55, $2A, $05, $00  ;   (U*U*UJ*U*..
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $55, $2A, $2A, $55, $2A, $55, $00, $00, $00, $00, $00  ;   *U**U*U.....
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $0A, $55, $2A, $2A  ;   ....*U*U.U**
        .byte $55, $2A, $55, $02, $00, $00, $00, $00, $00, $00, $00, $00  ;   U*U.........
        .byte $2A, $55, $2A, $55, $2A, $54, $2A, $29, $55, $2A, $55, $0A  ;   *U*U*T*)U*U.
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $54, $2A, $21, $55, $2A, $55, $2A, $00, $00, $00, $00  ;   *T*!U*U*....
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $51, $2A, $25  ;   ....*U*U*Q*%
        .byte $55, $2A, $55, $2A, $01, $00, $00, $00, $00, $00, $00, $00  ;   U*U*........
        .byte $2A, $55, $2A, $55, $2A, $51, $2A, $05, $55, $2A, $55, $2A  ;   *U*U*Q*.U*U*
        .byte $05, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $45, $2A, $15, $54, $2A, $55, $2A, $15, $00, $00, $00  ;   *E*.T*U*....
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $45, $2A, $55  ;   ....*U*U*E*U
        .byte $00, $2A, $55, $2A, $55, $00, $00, $00, $00, $00, $00, $00  ;   .*U*U.......
        .byte $2A, $55, $2A, $55, $2A, $15, $2A, $55, $00, $00, $55, $2A  ;   *U*U*.*U..U*
        .byte $55, $02, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   U.......*U*U
        .byte $2A, $15, $28, $55, $02, $00, $52, $2A, $55, $0A, $00, $00  ;   *.(U..R*U...
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $20, $55  ;   ....*U*U*U U
        .byte $0A, $00, $08, $2A, $55, $2A, $00, $00, $00, $00, $00, $00  ;   ...*U*......
        .byte $2A, $55, $2A, $55, $2A, $55, $02, $55, $2A, $00, $20, $28  ;   *U*U*U.U*. (
        .byte $55, $2A, $01, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   U*......*U*U
        .byte $2A, $55, $0A, $54, $2A, $01, $20, $01, $55, $2A, $05, $00  ;   *U.T*. .U*..
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $2A, $54  ;   ....*U*U*U*T
        .byte $2A, $05, $00, $01, $54, $2A, $15, $00, $00, $00, $00, $00  ;   *...T*......
        .byte $2A, $55, $2A, $55, $2A, $55, $2A, $50, $2A, $15, $00, $04  ;   *U*U*U*P*...
        .byte $40, $2A, $55, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   @*U.....*U*U
        .byte $2A, $55, $2A, $41, $2A, $55, $00, $10, $00, $2A, $55, $02  ;   *U*A*U...*U.
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $2A, $01  ;   ....*U*U*U*.
        .byte $2A, $55, $02, $50, $00, $28, $55, $0A, $00, $00, $00, $00  ;   *U.P.(U.....
        .byte $2A, $55, $2A, $55, $2A, $55, $2A, $00, $28, $55, $0A, $40  ;   *U*U*U*.(U.@
        .byte $00, $00, $55, $2A, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ..U*....*U*U
        .byte $2A, $55, $2A, $00, $20, $55, $2A, $00, $02, $00, $54, $2A  ;   *U*. U*...T*
        .byte $05, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $2A, $00  ;   ....*U*U*U*.
        .byte $00, $55, $2A, $01, $08, $00, $40, $2A, $55, $00, $00, $00  ;   .U*...@*U...
        .byte $2A, $55, $2A, $55, $2A, $55, $2A, $00, $00, $54, $2A, $05  ;   *U*U*U*..T*.
        .byte $28, $00, $00, $28, $55, $2A, $01, $00, $2A, $55, $2A, $55  ;   (..(U*..*U*U
        .byte $2A, $55, $2A, $00, $00, $50, $2A, $15, $20, $00, $00, $00  ;   *U*..P*. ...
        .byte $55, $2A, $15, $00, $2A, $55, $2A, $55, $2A, $55, $0A, $00  ;   U*..*U*U*U..
        .byte $00, $40, $2A, $55, $00, $01, $00, $00, $00, $00, $00, $00  ;   .@*U........
        .byte $2A, $55, $2A, $55, $2A, $55, $0A, $00, $00, $00, $2A, $55  ;   *U*U*U....*U
        .byte $02, $04, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $55, $0A, $00, $00, $00, $28, $55, $0A, $50, $00, $00  ;   *U....(U.P..
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $0A, $00  ;   ....*U*U*U..
        .byte $00, $00, $20, $55, $2A, $00, $02, $00, $00, $00, $00, $00  ;   .. U*.......
        .byte $2A, $55, $2A, $55, $2A, $55, $0A, $00, $00, $00, $00, $55  ;   *U*U*U.....U
        .byte $2A, $41, $02, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   *A......*U*U
        .byte $2A, $55, $02, $00, $00, $00, $00, $54, $2A, $55, $00, $00  ;   *U.....T*U..
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $02, $00  ;   ....*U*U*U..
        .byte $00, $00, $00, $54, $2A, $55, $00, $00, $00, $00, $00, $00  ;   ...T*U......
        .byte $2A, $55, $2A, $55, $2A, $55, $02, $00, $00, $00, $00, $50  ;   *U*U*U.....P
        .byte $2A, $15, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   *.......*U*U
        .byte $2A, $55, $02, $00, $00, $00, $00, $40, $2A, $05, $00, $00  ;   *U.....@*...
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $02, $00  ;   ....*U*U*U..
        .byte $00, $00, $00, $00, $28, $01, $00, $00, $00, $00, $00, $00  ;   ....(.......
        .byte $2A, $55, $2A, $55, $2A, $55, $02, $00, $00, $00, $00, $00  ;   *U*U*U......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $55, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *U..........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $00, $00  ;   ....*U*U*U..
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $55, $00, $00, $00, $00, $00, $00  ;   *U*U*U......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $55, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *U..........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $55, $00, $00  ;   ....*U*U*U..
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $15, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $15, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $15, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $15, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $15, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $15, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $05, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $05, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $05, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $05, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $05, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $05, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $01, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $01, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $01, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $01, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $00, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $00, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $2A, $00, $00, $00, $00, $00, $00, $00  ;   *U*U*.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $2A, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   *...........
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $2A, $00, $00, $00  ;   ....*U*U*...
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $2A, $55, $2A, $55, $0A, $00, $00, $00, $00, $00, $00, $00  ;   *U*U........
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $2A, $55, $2A, $55  ;   ........*U*U
        .byte $0A, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $2A, $55, $2A, $55, $0A, $00, $00, $00  ;   ....*U*U....
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............

toggle_ul:
        lda #$20
        sta $08
        lda #$10
        sta $06
        lda #$00
        sta $07
        sta $05
        tay
        jmp xor_runs

toggle_ii:
        lda #$20
        sta $08
        lda #$1A
        sta $06
        lda #$00
        sta $07
        tay
        lda #$40
        sta $05
        jmp xor_runs

toggle_fl:
        lda #$20
        sta $08
        lda #$80
        sta $06
        lda #$00
        sta $07
        sta $05
        tay
        jmp xor_runs

toggle_wii:
        lda #$20
        sta $08
        lda #$8C
        sta $06
        lda #$00
        sta $07
        sta $05
        tay
        jmp xor_runs

advance_destination:
        inc $07
        bne L71E1
        inc $08
        lda $08
        cmp #$40
        bne L71E1
        pla
        pla
        lda #$00
        sta ($05),y
        jsr advance_source
        sta ($05),y
        jsr advance_source
        sta ($05),y
        jsr advance_source

L71E1:
        rts

advance_source:
        inc $05
        bne L71E1
        inc $06
        rts

L71E9:
        lda #$20
        sta $08
        lda #$40
        sta $06
        lda #$00
        sta $07
        sta $05
        tay

; $05/06 points to a sequence of destination words and XOR data. Zero high byte ends it.
xor_runs:
        lda ($05),y
        sta $07
        jsr advance_source
        lda ($05),y
        sta $08
        beq L71E1
        jsr advance_source

xor_byte:
        lda ($05),y
        jsr advance_source
        cmp #$00
        beq xor_runs
        eor ($07),y
        sta ($07),y
        jsr advance_destination
        jmp xor_byte

L721B:
        ldx #$20
        stx $7229
        lda #$40
        sta $722C
        ldy #$00

L7227:
        lda $FF00,y
        sta $FF00,y
        iny
        bne L7227
        inc $7229
        inc $722C
        dex
        bne L7227
        bit $C055
        rts
