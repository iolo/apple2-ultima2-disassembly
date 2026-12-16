; Linked separately. No new zero page allocation. Entry from main RAM,
; main ZP, ROM reads, LC2 writes off. Single-threaded like BIOS.SUBS.
.setcpu "6502"
.include "runtime.inc"
.org $a120
.export install, inline_ko, redirect, item, talk, local, glyph, area, signs
.export loaded, overflow, code_end, invalid, draw_id, emit, start_area

install:
        jsr $b706
        .word $ab00
        .asciiz "HTXT"
        bcs install
        jsr $b706
        .word $9700
        .asciiz "BIOS.SUBS"
        bcs install
        jsr $b706
        .word $2000
        .asciiz "KO.FONT"
        bcs install
        lda $baf6
        cmp #<FONT_SIZE
        bne install
        lda $baf7
        cmp #>FONT_SIZE
        bne install
        php
        sei
        bit $c083
        bit $c083
        ldx #0
copy:
.repeat 12,I
        lda $2000+I*$100,x
        sta $d400+I*$100,x
.endrepeat
.repeat 4,I
        lda $2c00+I*$100,x
        sta $b300+I*$100,x
.endrepeat
        lda $3000,x
        sta $9500,x
        cpx #<FONT_SIZE
        bcs copied
        lda $3100,x
        sta $9600,x
copied: inx
        bne copy
        bit $c082
        plp
        jmp $971b

; Return PC points at the JSR high byte. Add original span, not decoded length.
; X preserved, Y=0, A=0, Z=1. No dependency on the caller's decimal flag.
redirect:
        lda #1
        bne enter
inline_ko:
        lda #0
enter:  sta indirect
        stx saved_x
        php
        cld
        tsx
        lda $0102,x
        sta fetch+1
        lda $0103,x
        sta fetch+2
        jsr advance
        jsr next
        ldy #0
        cmp #0
        bne short
        iny
        lda #<FORM_SIZE
short:  clc
        adc $0102,x
        sta $0102,x
        tya
        adc $0103,x
        sta $0103,x
        lda indirect
        bne :+
        jmp record
:
        jsr next
        cmp #REDIRECT_COUNT
        bcs bad
        tax
        lda off_lo,x
        ldy off_hi,x
        jmp point

; STD $4012 and ULTIMA's $5AF4 callers retain original selector arithmetic.
item:   stx saved_x
        php
        cld
        cmp #$13
        bcc bad
        cmp #$4c
        bcs bad
        tax
        lda $42f2,x
        ldy $432b,x
        jmp point
local:  stx saved_x
        php
        cld
        tya
        beq bad
        cmp #11
        bcs bad
        tax
        lda $fd
        cmp #$5c
        beq pub
        cmp #$60
        bne bad
        lda CLUE-1,x
        ldy CLUE+9,x
        jmp point
pub:    lda PUB-1,x
        ldy PUB+9,x
        jmp point
bad:    jmp reject
talk:   stx saved_x
        php
        cld
        tax
        beq bad
        cpx #6
        bcs bad
        jsr active
        bcs bad
        lda $4f02,x
        cmp #8
        bcc bad
        tay
        lda $4f00,y
        beq bad
        clc
        adc $4f02,x
        bcs bad
        tya
        ldy #$4f
point:  sta fetch+1
        sty fetch+2
record: jsr next
        ldy #0
        cmp #0
        bne length
        iny
        jsr next
length: sta left
        sty left+1
        lda #0
        sta invalid
loop:   lda left
        ora left+1
        beq done
        jsr consume
        cmp #$60
        bcs korean
        cmp #$20
        bcs latin
        cmp #7
        beq latin
        cmp #10
        beq latin
        cmp #13
        bne reject
latin:  ora #$80
        jsr $9712
        jmp loop
korean: cmp #$fe
        bcs pair
        sec
        sbc #$60
        ldx #0
        beq send
pair:   and #1
        tax
        lda left
        ora left+1
        beq reject
        jsr consume
        clc
        adc #158
        bcc send
        inx
send:   jsr draw_id
        bcc loop
reject: lda #1
        sta invalid
done:   plp
        ldx saved_x
        ldy #0
        lda #0
        rts
consume:
        lda left
        bne dec_low
        dec left+1
dec_low:
        dec left
next:
fetch:  lda $ffff
advance:
        inc fetch+1
        bne advanced
        inc fetch+2
advanced:
        rts

; X:A is ordinal. Syllables 0..383 LC2, 384..511 main high, 512+ main low.
draw_id:
        cpx #2
        bcc valid
        bne invalid_id
        cmp #GLYPH_COUNT-512
        bcs invalid_id
valid:  stx ptr+1
.repeat 3
        asl a
        rol ptr+1
.endrepeat
        sta ptr
        lda ptr+1
        cmp #12
        bcc lc
        cmp #16
        bcc high
        adc #$95-17
        bne ready
high:   adc #$b3-12
        bne ready
lc:     adc #$d4
ready:  sta ptr+1
        lda #$7f
        jsr $9712
        clc
invalid_id:
        rts

; JMP from $99AE after BIOS has applied wrapping and set its destination.
; $7F is private to these calls. Do not bank across ROM, scroll or MLI.
glyph:  cpx #$7f
        beq custom
        stx $99d5
        clc
        jmp $99b1
custom: lda ptr
        sta read+1
        lda ptr+1
        sta read+2
        php
        sei
        bit $c080
        ldx #7
read:   lda $ffff,x
        sta scratch,x
        dex
        bpl read
        bit $c082
        plp
        lda #<scratch
        sta $99d5
        lda #>scratch
        sta $99d6
        jmp $99c4

; Invalidate both on every area change, even when no TLK will follow.
start_area:
        lda #0
        sta loaded
        clc
        lda $4e13
        jmp $6734
area:   lda $6776
        sta title+4
        sta map+3
        lda $6777
        sta title+5
        sta map+4
retry:  lda #0
        sta loaded
        jsr $b706
        .word $4f00
title:  .asciiz "TLK.00"
        bcs failure
        lda $baf7
        cmp #1
        bne failure
        lda $baf6
        bne failure
        jsr $b706
        .word $8700
map:    .asciiz "KO.00"
        bcs failure
        lda $baf7
        cmp #2
        bne failure
        lda $baf6
        bne failure
        ldx #2
check:  lda $4f00,x
        cmp $8700,x
        bne failure
        dex
        bpl check
        inc loaded
        jsr active
        bcc success
failure:
        lda #0
        sta loaded
        jsr $970c
        jmp retry
success:
        rts
active: lda loaded
        beq stale
        lda $4e13
        cmp $4f00
        bne stale
        lda $4e14
        cmp $4f01
        bne stale
        lda $4e37
        beq earth
        lda #1
earth:  cmp $4f02
        bne stale
        clc
        rts
stale:  sec
        rts

; UPDATE $AA93. A column is two bytes wide, with half tiles at both
; edges. Viewport begins eight scanlines into the top row of tiles.
signs:  jsr active
        bcc overlay
return: ldx #0
        lda $4b00,x
        jmp $aa98
overlay:
        lda $fe
        pha
        lda $ff
        pha
        lda $24
        pha
        lda $25
        pha
        lda $dd
        pha
        lda #$ff
        sta $dd
        lda #3
        sta $fe
        lda #$87
        sta $ff
line:   ldy #0
        lda ($fe),y
        bne row
        jmp finish
row:    sta span
        iny
        lda ($fe),y
        sec
        sbc $03
        and #$3f
        cmp #10
        bcs skip
        asl a
        sta top
        asl a
        asl a
        sta index
        asl a
        adc index
        ; 24*r minus 4*r = 20*r
        sec
        sbc top
        sbc top
        sta index
        iny
        lda ($fe),y
        sec
        sbc $02
        sta col
        iny
        lda ($fe),y
        sta tiles
cell:   iny
        lda ($fe),y
        sta tile
        and #$7f
        beq pass
        lda col
        and #$3f
        sta col
        cmp #20
        bcs pass
        clc
        adc index
        tax
        lda $4b00,x
        and #$7f
        eor tile
        and #$7f
        bne pass
        sty pos
        jsr paint
        ldy pos
pass:   bit tile
        bpl no_pair
        iny
        iny
        iny
        iny
no_pair:
        inc col
        dec tiles
        bne cell
skip:   clc
        lda $fe
        adc span
        sta $fe
        bcs :+
        jmp line
:
        inc $ff
        lda $ff
        cmp #$89
        bcs :+
        jmp line
:
finish: pla
        sta $dd
        pla
        sta $25
        pla
        sta $24
        pla
        sta $ff
        pla
        sta $fe
        jmp return

paint:  lda col
        asl a

        sta $24
        lda #1
        sta side
        jsr half
        inc $24
        lda #3
        sta side
half:   lda $24
        beq clipped
        cmp #39
        bcs clipped
        lda top
        sta $25
        beq bottom
        lda #$a0
        jsr $998f
bottom: inc $25
        lda $25
        cmp #19
        bcs upper
        lda #$a0
        jsr $998f
        jmp letters
upper:  dec $25
letters:
        bit tile
        bpl clipped
        lda pos
        clc
        adc side
        tay
        lda ($fe),y
        sta ptr
        iny
        lda ($fe),y
        sta ptr+1
emit:   lda #$7f
        jsr $998f
clipped:
        rts

loaded:   .byte 0
indirect: .byte 0
saved_x:  .byte 0
invalid:  .byte 0
left:     .word 0
ptr:      .word 0
scratch:  .res 8,0
span:     .byte 0
top:      .byte 0
col:      .byte 0
tiles:    .byte 0
tile:     .byte 0
index:    .byte 0
pos:      .byte 0
side:     .byte 0
code_end:
off_lo: .include "lo.inc"
off_hi: .include "hi.inc"
overflow:
        .incbin "overflow.bin"
