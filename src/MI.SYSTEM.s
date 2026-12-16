; MI.SYSTEM | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
prodos_mli           = $BF00
speaker              = $C030
home                 = $FC58
cout                 = $FDED

.org $2000

system_entry:
        jmp install

; ProDOS startup header and pathname buffers ($2006 length, $2007 name, $2047 prefix)
        .byte $EE, $EE, $40, $08, $4D, $49, $2E, $48, $45, $4C, $4C, $4F  ;   nn@.MI.HELLO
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
        .byte $00  ;   .

; Disable interrupts and reset the stack. ROM MOVE uses $3C..3F inclusive and $42/43 destination.
; Copy the stack-page launcher before installing the four resident pages.
install:
        sei
        lda #$69
        sta $03F2
        lda #$FF
        sta $03F3
        eor #$A5
        sta $03F4
        lda #$00
        sta $BFFD
        lda #$01
        sta $BFFC
        ldx #$FF
        txs
        lda #$15
        jsr cout
        jsr $FE89
        jsr $FE93
        jsr $FB39
        jsr home
        lda #$F5
        sta $3C
        lda #$21
        sta $3D
        lda #$8B
        sta $3E
        lda #$22
        sta $3F
        lda #$00
        sta $42
        lda #$01
        sta $43
        ldy #$00
        jsr $FE2C
        lda #$0A
        jsr $FB5B
        lda #$05
        sta $24
        jsr print_boot
        .byte "                           ",0
        lda #$17
        jsr $FB5B
        lda #$00
        sta $24
        jsr print_boot
        .byte "                                      ",0
        lda #$8C
        sta $3C
        lda #$22
        sta $3D
        lda #$8B
        sta $3E
        lda #$26
        sta $3F
        lda #$00
        sta $42
        lda #$B7
        sta $43
        ldy #$00
        jsr $FE2C
        lda $BF6F
        ora #$C0
        sta $BF6F
        lda $BF6E
        ora #$01
        sta $BF6E
        lda $BF98
        and #$30
        cmp #$30
        bne L2172
        lda #$FF
        sta $C009
        sta print_boot
        sta $0101
        sta $C008

L2172:
        lda $BF30
        sta $BAFB
        ldy $2006
        bne L21A8
        lda #$0F
        jsr $FB5B
        lda #$06
        sta $24
        jsr print_boot
        high_text "Can't find a startup file."
        .byte $8D,$00
        jmp L0133

L21A8:
        lda #$00
        sta $2007,y
        lda #$C7
        jsr file_api
        lda $BA79
        bne L21E6
        lda $2007
        and #$7F
        cmp #$2F
        beq L21E6
        ldy $0280

L21C3:
        lda $0280,y
        and #$7F
        cmp #$2F
        beq L21CF
        dey
        bne L21C3

L21CF:
        cpy #$02
        bcc L21E6
        lda #$00
        sta $2047,y

L21D8:
        lda $0280,y
        sta $2046,y
        dey
        bne L21D8
        jsr LB72A
        .word $2047

L21E6:
        ldy $2006

L21E9:
        lda $2006,y
        sta $02C0,y
        dey
        bpl L21E9
        jmp launch

.org $0100

; Consume NUL text after JSR. The pulled return address becomes the operand at $0111/12.
print_boot:
        pla
        sta $0111
        pla
        sta $0112

L0108:
        inc $0111
        bne L0110
        inc $0112

L0110:
        lda $FFFF
        beq L012A
        ora #$80
        ldx $FBB3
        cpx #$06
        beq L0124
        cmp #$E0
        bcc L0124
        and #$DF

L0124:
        jsr cout
        jmp L0108

L012A:
        lda $0112
        pha
        lda $0111
        pha
        rts

L0133:
        lda #$06
        sta $24
        jsr print_boot
        high_text "Press a key to continue..."
        .byte $00
        jsr $FD0C
        jsr LB712
        clc

L015C:
        bcc L015C

; $B727 takes a pointer to a path. On error A supplies the status printed below.
launch:
        jsr LB727
        .word $2007
        pha
        lda #$0F
        jsr $FB5B
        lda #$07
        sta $24
        jsr print_boot
        high_text "<< Startup Error #$   >>"
        .byte $00
        lda #$1A
        sta $24
        pla
        jsr $FDDA
        jsr $FD8E
        jmp L0133

.org $B700

file_api:
        jmp call_mli

load_file:
        jmp LB74C

load_at:
        jmp LB765

write_file:
        jmp LB774

chain:
        jmp LB7D8

set_prefix:
        jmp LB88B

LB712:
        jmp LB8B7

LB715:
        jmp LB8CD

LB718:
        jmp LB8D6

LB71B:
        jmp LB8F2

LB71E:
        jmp LB748

LB721:
        jmp LB761

LB724:
        jmp LB770

LB727:
        jmp LB7D4

LB72A:
        jmp LB887

LB72D:
        jmp LB8A7

LB730:
        jmp LB8A3

LB733:
        jmp LB916

LB736:
        jmp LB91A

LB739:
        jmp error_tone

; API scratch $B73C..47, including saved registers and address/count
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............

LB748:
        lda #$82
        bne LB74E

LB74C:
        lda #$02

LB74E:
        jsr capture_call

LB751:
        jsr copy_path
        jsr file_info
        bcs LB75E
        lda #$01
        jsr transfer_file

LB75E:
        jmp return_status

LB761:
        lda #$83
        bne LB767

LB765:
        lda #$03

LB767:
        jsr capture_call
        jsr read_buffer
        jmp LB751

LB770:
        lda #$84
        bne LB776

LB774:
        lda #$04

LB776:
        jsr capture_call
        jsr read_buffer
        jsr read_count
        jsr copy_path
        jsr file_info
        bcc LB7AE
        ldx $B73F
        stx $BAC0
        ldy $B740
        sty $BAC1
        lda #$06
        sta $BABF
        ldx #$C3
        ldy #$01
        stx $BABE
        sty $BAC2
        lda #$C0
        jsr call_mli
        bcs return_status
        jsr file_info
        bcs return_status

LB7AE:
        lda #$02
        jsr transfer_file

; Save the result in $B743. Carry set selects error feedback and close-all cleanup.
return_status:
        sta $B743
        bcc restore_caller
        jsr error_tone
        jsr error_tone
        jsr close_ref
        sec

restore_caller:
        lda $B95C
        pha
        lda $B95B
        pha
        lda $B743
        ldx $B746
        ldy $B747
        rts

LB7D4:
        lda #$81
        bne load_and_execute

LB7D8:
        lda #$01

; Use the file auxiliary address. LB801 transfers control by jumping through the read buffer address.
load_and_execute:
        jsr capture_call
        jsr copy_path
        jsr file_info
        bcs return_status
        lda #$01
        jsr transfer_file
        bcs return_status
        lda $B95C
        pha
        lda $B95B
        pha
        ldx $B746
        ldy $B747
        jsr LB801
        clc
        lda #$00
        rts

LB801:
        jmp ($BAF2)

; Open BIN, choose catalog aux or caller address, then EOF or explicit count.
; $BAF2..5 are the shared READ/WRITE buffer and request count.
transfer_file:
        ldx #$06
        jsr open_ref
        bcs LB886
        lda $B73E
        ldx $B73F
        ldy $B740
        cmp #$03
        bcs LB81E
        ldx $BAD4
        ldy $BAD5

LB81E:
        stx $BAF2
        sty $BAF3
        ldx $B741
        ldy $B742
        cmp #$04
        beq set_transfer_count
        lda #$D1
        jsr call_mli
        bcs LB886
        ldx $BAE3
        ldy $BAE4
        lda $BAE5
        beq set_transfer_count
        lda #$0E
        sec
        rts

set_transfer_count:
        stx $BAF4
        sty $BAF5
        ldx $B73E
        lda #$CA
        cpx #$04
        bne submit_io
        lda #$CB
        jsr call_mli
        bcs LB886
        lda $B740
        sta $BAD5
        lda $B73F
        sta $BAD4
        jsr LB9A6
        bcs LB886
        lda #$00
        sta $BAE5
        lda $BAF7
        sta $BAE4
        lda $BAF6
        sta $BAE3
        lda #$D0

submit_io:
        jsr call_mli
        bcs LB886
        jsr close_current

LB886:
        rts

LB887:
        lda #$85
        bne LB88D

LB88B:
        lda #$05

LB88D:
        jsr capture_call
        jsr copy_path
        lda #$C6
        jsr call_mli
        bcs LB8A0
        ldx $BF30
        stx $BAFB

LB8A0:
        jmp return_status

LB8A3:
        lda #$88
        bne LB8A9

LB8A7:
        lda #$08

LB8A9:
        jsr capture_call
        jsr copy_path
        lda #$C1
        jsr call_mli
        jmp return_status

LB8B7:
        jsr close_ref
        ldx #$05
        lda #$00

LB8BE:
        sta $BAF1,x
        dex
        bpl LB8BE
        dec $03F4
        jsr prodos_mli
        .byte $65,$F0,$BA ; command and parameter pointer

LB8CD:
        lda #$86
        jsr capture_call
        lda #$80
        bne LB8DD

LB8D6:
        lda #$87
        jsr capture_call
        lda #$81

LB8DD:
        sta $B8EC
        jsr LB989
        stx $BAFE
        sty $BAFF
        jsr prodos_mli
        .byte $00,$FA,$BA ; command and parameter pointer

LB8EF:
        jmp return_status

LB8F2:
        sta $BAFB
        clc
        rts

; Save A/X/Y and remove the caller return PC under our own. Patch next_inline to read parameters.
capture_call:
        sta $B73D
        and #$3F
        sta $B73E
        stx $B746
        sty $B747
        pla
        tay
        pla
        tax
        pla
        sta $B95B
        pla
        sta $B95C
        txa
        pha
        tya
        pha
        rts

LB916:
        lda #$00
        beq LB91C

LB91A:
        lda #$80

LB91C:
        jsr capture_call
        jsr copy_path
        clc
        bcc LB8EF

; Choose inline versus indirect reader from bit 7. X counts bytes copied after $BA79.
copy_path:
        ldx #$52
        ldy #$B9
        bit $B73D
        bpl LB93B
        jsr read_word
        stx $B95F
        sty $B960
        ldx #$5E
        ldy #$B9

LB93B:
        stx $B945
        sty $B946
        ldx #$FF

LB943:
        inx
        jsr next_inline
        beq LB94E
        sta $BA7A,x
        bne LB943

LB94E:
        stx $BA79
        rts

next_inline:
        inc $B95B
        bne LB95A
        inc $B95C

LB95A:
        lda $FFFF
        rts

next_indirect:
        lda $FFFF
        inc $B95F
        bne LB969
        inc $B960

LB969:
        cmp #$00
        rts

read_word:
        jsr next_inline
        tax
        jsr next_inline
        tay
        rts

read_buffer:
        jsr read_word
        stx $B73F
        sty $B740
        rts

read_count:
        jsr read_word
        stx $B741
        sty $B742
        rts

LB989:
        jsr read_word
        stx $B995
        sty $B996
        ldy #$01

LB994:
        lda $FFFF,y
        pha
        dey
        bpl LB994
        pla
        tax
        pla
        tay
        rts

file_info:
        ldy #$0A
        lda #$C4
        bne LB9B4

LB9A6:
        lda #$00
        ldx #$03

LB9AA:
        sta $BAD9,x
        dex
        bpl LB9AA
        ldy #$07
        lda #$C3

LB9B4:
        sty $BACF
        jmp call_mli

open_ref:
        cpx $BAD3
        bne LB9D8
        and $BAD2
        beq LB9DC
        lda #$C8
        jsr call_mli
        bcs LB9D7
        lda $BAEB
        sta $BAF1
        sta $BAF9
        sta $BAE2

LB9D7:
        rts

LB9D8:
        lda #$0D
        sec
        rts

LB9DC:
        lda #$0A
        sec
        rts

close_ref:
        lda #$00
        sta $BAF9

close_current:
        lda #$CC
        jmp call_mli

error_tone:
        bit $B73C
        bmi LBA0C
        php
        sei
        lda #$20
        sta $BA0D

LB9F6:
        lda #$02
        jsr $FCA8
        sta speaker
        lda #$24
        jsr $FCA8
        sta speaker
        dec $BA0D
        bne LB9F6
        plp

LBA0C:
        rts

; $BA0D sound counter
        .byte $00  ;   .

; A = ProDOS command. Select the parameter list by low five bits. C clear on success.
; The inline command and address following JSR $BF00 are modified before each call.
call_mli:
        sta $BA1D
        and #$1F
        tax
        lda $BA3D,x
        sta $BA1E

patched_mli:
        jsr prodos_mli
        .byte $00,$7A,$BA ; command and parameter pointer
        bcs LBA23
        rts

LBA23:
        sta $B745
        ldy $BA1D
        sty $B744
        ldx #$12

LBA2E:
        cmp $BA51,x
        beq LBA38
        dex
        bpl LBA2E
        ldx #$13

LBA38:
        lda $BA64,x
        sec
        rts

; MLI parameter offsets, error translation and pathname/parameter workspace
        .byte $BB, $C7, $CA, $CF, $CF, $E1, $C7, $C7, $E6, $EC, $F0, $F0  ;   ;GJOOaGGflpp
        .byte $F8, $F8, $E1, $E1, $E1, $E1, $E1, $E1, $28, $2B, $40, $41  ;   xxaaaaaa(+@A
        .byte $42, $43, $44, $45, $46, $47, $48, $49, $4B, $4C, $4D, $4E  ;   BCDEFGHIKLMN
        .byte $50, $53, $56, $03, $04, $10, $0C, $0C, $12, $06, $06, $07  ;   PSV.........
        .byte $13, $09, $11, $0D, $05, $02, $0A, $14, $0B, $0C, $08, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00  ;   ............
        .byte $00, $00, $00, $00, $00, $00, $07, $79, $BA, $C3, $00, $00  ;   .......y:C..
        .byte $00, $00, $00, $00, $00, $00, $01, $79, $BA, $02, $79, $BA  ;   .......y:.y:
        .byte $00, $02, $00, $79, $BA, $00, $00, $00, $00, $00, $00, $00  ;   ...y:.......
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $02, $00, $00, $00  ;   ............
        .byte $00, $03, $79, $BA, $00, $BB, $00, $03, $00, $7F, $0D, $04  ;   ..y:.;......
        .byte $00, $00, $00, $00, $00, $00, $00, $01, $00, $03, $00, $00  ;   ............
        .byte $BB, $00, $00  ;   ;..
