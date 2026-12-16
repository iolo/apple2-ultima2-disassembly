; ULTIMA.II.OBJ | See docs/recovery.md. Addresses are phase specific.
.setcpu "6502"
.include "text.inc"
world_x              = $0000
world_y              = $0001
tile_n               = $0013
tile_s               = $0014
tile_e               = $0015
tile_w               = $0016
print_inline         = $4006
map_cell             = $4015
cursor_xy            = $4045
object_x             = $4D00
object_y             = $4D20
object_tile          = $4D60
object_action        = $4DA0
player               = $4E00
region               = $4E13
location             = $4E14
saved_x              = $4E24
saved_y              = $4E25
last_command         = $4E27
clear_window         = $9706
put_char             = $9712
poll_key             = $9724
select_player        = $9727
update_view          = $A900
load_file            = $B703
load_at              = $B706
write_file           = $B709
chain                = $B70C
keyboard             = $C000
strobe               = $C010
speaker              = $C030
graphics             = $C050
hires                = $C057

object_direction     = $4000
object_delta         = $4003
invert_view          = $4009
print_name           = $400F
item_name            = $4012
sound_chirp          = $4018
sound_1b             = $401B
sound_21             = $4021
sound_24             = $4024
sound_27             = $4027
sound_2a             = $402A
sound_30             = $4030
sound_33             = $4033
sign                 = $4036
absolute_value       = $403C
show_stats           = $403F
random_byte          = $4048
draw_dot             = $4051
print_ax             = $9700
print_number         = $970F
save_speed           = $971E
restore_speed        = $9721
draw_frame           = $972D
normalize_key        = $9736
object_hp            = $4D40
under_tile           = $4D80
target_x             = $4DC0
target_y             = $4DE0
fuel                 = $4EAF
planet               = $4E37
torches              = $4E2E
avatar_tile          = $0011
center_tile          = $0012
flash_direction      = $404B
toggle_shape         = $404E
show_floor_map       = $9730
show_ztats           = $9733
sex_key              = $4E10
class_index          = $4E11
strength             = $4E15
agility              = $4E16
charisma             = $4E18
intelligence         = $4E1A
hp_hi                = $4E1B
hp_lo                = $4E1C
food_hi              = $4E1D
food_lo              = $4E1E
food_fraction        = $4E1F
exp_hi               = $4E20
exp_lo               = $4E21
gold_hi              = $4E22
gold_lo              = $4E23
.org $5000

; Install /PLAYER prefix and read a page at $4E00. Empty name loops until ESC.
load_player:
        jsr clear_window
        ldy #$0C
        ldx #$0A
        jsr cursor_xy
        jsr select_player
        jsr load_at
        .word $4E00
        .byte "PLAYER",0
        lda player
        bne init_game
        ldy #$0C
        ldx #$0A
        jsr cursor_xy
        jsr print_inline
        high_text "No character on disk"
        .byte $00
        bit strobe

L5040:
        jsr poll_key
        cmp #$9B
        bne L5040
        jmp load_player

init_game:
        lda #$14
        sta $22
        lda #$1D
        sta $21
        jsr draw_frame
        jsr load_area
        bit strobe
        lda class_index
        asl a
        clc
        adc #$78
        sta avatar_tile
        lda #$00
        sta $D9
        sta $DA
        sta $DB
        sta $DC
        lda saved_x
        sta world_x
        lda saved_y
        sta world_y
        lda $4E33
        beq L508E
        lda $4E34
        sta $F4
        lda $4E35
        sta $F5
        jsr map_cell
        lda #$50
        sta ($06),y

L508E:
        ldx #$FF
        lda #$FF

L5092:
        dex
        sta $4B00,x
        sta $4C00,x
        bne L5092
        jsr update_view
        lda hires
        lda graphics
        jsr clear_window
        lda #$FF
        sta $10
        jsr show_stats

L50AE:
        lda location
        cmp #$04
        bcc prompt
        jmp dungeon_loop

; Timed input loop. Refresh the map and update counters until keyboard bit 7 or timeout.
prompt:
        jsr print_inline
        high_text "Cmd: "
        .byte $00
        jsr L68F4
        jsr L68F4
        jsr L68F4
        jsr L68F4
        jsr L6849
        lda #$00
        sta $F2
        lda #$E8
        sta $F3
        lda $DC
        beq wait_command
        lda #$14
        sta $FC

L50E0:
        jsr print_inline
        high_text "Z"
        .byte $00
        ldx #$FF

L50E7:
        dex
        nop
        nop
        nop
        nop
        nop
        bne L50E7
        dec $FC
        bne L50E0
        jmp finish_turn

wait_command:
        lda keyboard
        bmi process_key
        inc $F2
        bne wait_command
        lda avatar_tile
        cmp #$26
        bne L5108
        jsr sound_21

L5108:
        jsr update_view
        jsr L68F4
        jsr L68F4
        jsr L68F4
        jsr L68F4
        jsr L6849
        inc $DE
        inc $F3
        bne wait_command
        inc $DF
        lda #$00
        sta $FB
        jsr print_inline
        high_text "Pass"
        .byte $00

; Subtract $10 tenths in decimal notation across three food bytes. Borrow leads to $672D.
pass_cost:
        sed
        sec
        lda food_fraction
        sbc #$0A
        sta food_fraction
        lda food_lo
        sbc #$00
        sta food_lo
        lda food_hi
        sbc #$00
        sta food_hi
        cld
        bcs L514E
        jmp L672D

L514E:
        jmp finish_turn

; Store the normalized key in the save page. Space passes, Return and slash change Y, arrows change X.
process_key:
        jsr normalize_key
        sta last_command
        sta strobe
        lda last_command
        cmp #$A0
        bne L5170
        lda #$00
        sta $FB
        jsr print_inline
        high_text "Pass"
        .byte $00
        jmp pass_cost

L5170:
        cmp #$8D
        bne L5190

north:
        dec world_y
        jsr print_inline
        high_text "North"
        .byte $00
        lda tile_n
        jsr test_terrain
        cmp #$00
        beq L518D
        inc world_y
        jmp invalid_move

L518D:
        jmp moved

L5190:
        cmp #$AF
        bne L51B0

; Try y+1. Test the neighbor cached by UPDATE.OBJ. Zero accepts, otherwise roll back Y.
south:
        inc world_y
        jsr print_inline
        high_text "South"
        .byte $00
        lda tile_s
        jsr test_terrain
        cmp #$00
        beq L51AD
        dec world_y
        jmp invalid_move

L51AD:
        jmp moved

L51B0:
        cmp #$88
        bne L51CF

west:
        dec world_x
        jsr print_inline
        high_text "West"
        .byte $00
        lda tile_w
        jsr test_terrain
        cmp #$00
        beq L51CC
        inc world_x
        jmp invalid_move

L51CC:
        jmp moved

L51CF:
        cmp #$95
        bne L51F7

east:
        inc world_x
        jsr print_inline
        high_text "East"
        .byte $00
        lda tile_e
        jsr test_terrain
        cmp #$00
        beq L51EB
        dec world_x
        jmp invalid_move

L51EB:
        jmp moved

moved:
        lda $FB
        eor #$FF
        sta $FB
        jmp finish_turn

L51F7:
        pha
        lda #$00
        sta $FB
        pla

L51FD:
        cmp #$C1
        bcs L521B
        jmp L6714

invalid_move:
        jsr print_inline
        high_text "--Invalid move!"
        .byte $87,$00
        jmp finish_turn

L521B:
        cmp #$DB
        bcc dispatch
        jmp L6714

; A is high-bit A..Z. Double the zero-based index to patch the absolute JMP below.
dispatch:
        sec
        sbc #$C1
        asl a
        tay
        lda commands,y
        sta patched_jump+1
        lda commands+1,y
        sta patched_jump+2

patched_jump:
        jmp $FFFF

commands:
        .word cmd_attack
        .word cmd_board
        .word cmd_cast
        .word cmd_descend
        .word cmd_enter
        .word cmd_fire
        .word cmd_get
        .word cmd_hyperspace
        .word cmd_ignite
        .word cmd_jump
        .word cmd_klimb
        .word cmd_launch
        .word cmd_magic
        .word cmd_negate
        .word cmd_offer
        .word cmd_pass
        .word cmd_quit
        .word cmd_ready
        .word cmd_steal
        .word cmd_transact
        .word cmd_unlock
        .word cmd_view
        .word cmd_wear
        .word cmd_xit
        .word cmd_yell
        .word cmd_ztats

; Reset input timers and route by location. Values four and above enter the first-person loop.
finish_turn:
        lda #$8D
        jsr put_char
        lda #$00
        sta $F3
        sta $F1
        sta $F2
        lda location
        beq L529F
        cmp #$01
        bne L5283
        jmp L5703

L5283:
        cmp #$02
        bne L528A
        jmp L5703

L528A:
        cmp #$03
        bne L5291
        jmp L5703

L5291:
        cmp #$04
        bne L5298
        jmp L57E9

L5298:
        cmp #$05
        bne L529F
        jmp L57E9

L529F:
        ldx #$1F

scan_objects:
        lda object_tile,x
        beq next_object
        lda avatar_tile
        cmp #$22
        bne nearby_check
        lda $FB
        bpl nearby_check
        lda object_tile,x
        cmp #$48
        beq nearby_check
        cmp #$3C
        beq nearby_check
        cmp #$2C
        beq nearby_check
        lda avatar_tile
        cmp #$22
        bne nearby_check

next_object:
        dex
        bne scan_objects
        jmp try_spawn

; X = live slot. Both signed distances must have magnitude below three.
; Only a random byte below $20 proceeds to the special tile handlers.
nearby_check:
        jsr object_delta
        stx $FA
        lda $17
        jsr absolute_value
        cmp #$03
        bcs object_step
        lda $18
        jsr absolute_value
        cmp #$03
        bcs object_step
        jsr random_byte
        ldx $FA
        cmp #$20
        bcs object_step
        lda object_tile,x
        cmp #$34
        bne L52F8
        jsr paralyze_legs
        jmp object_step

L52F8:
        cmp #$38
        bne L5302
        jsr paralyze_arms
        jmp object_step

L5302:
        cmp #$F8
        bne L530C
        jsr magic_missile
        jmp object_step

L530C:
        cmp #$3C
        bne object_step
        jsr sleep_spell

; Recover the saved slot. Compute unit steps toward the player, reversing for weak actors.
object_step:
        ldx $FA
        jsr object_direction
        lda object_hp,x
        cmp #$0F
        bcs L532D
        sec
        lda #$00
        sbc $17
        sta $17
        sec
        lda #$00
        sbc $18
        sta $18

L532D:
        clc
        lda object_x,x
        adc $17
        and #$3F
        cmp world_x
        beq L533C
        jmp L6613

L533C:
        clc
        lda object_y,x
        adc $18
        and #$3F
        cmp world_y
        beq L534B
        jmp L6613

L534B:
        inc $F1
        stx $FC
        lda object_tile,x
        cmp #$FC
        bne L5359
        jsr L56C7

L5359:
        jsr random_byte
        ldx $FC
        cmp #$00
        bmi L537C
        and #$07
        cmp $4E2C
        bcc L537C
        inc $F2
        lda object_hp,x
        lsr a
        lsr a
        sec
        adc $F3
        ldy center_tile
        cpy #$06
        bne L537A
        asl a

L537A:
        sta $F3

L537C:
        lda location
        beq L5384
        jmp L571E

L5384:
        jmp next_object

L5387:
        jsr update_view

L538A:
        lda $F1
        beq L53AF
        lda #$7E
        sta $A0
        lda #$00
        sta $A1
        lda #$6F
        sta $A2
        jsr sound_1b
        dec $F1
        dec $F2
        bmi L538A
        jsr toggle_shape
        jsr sound_27
        jsr toggle_shape
        jmp L538A

L53AF:
        lda $F3
        beq L53E8
        jsr random_byte
        and $F3
        and #$77
        clc
        adc #$01
        sta $F3
        sed
        sec
        lda hp_lo
        sbc $F3
        sta hp_lo
        lda hp_hi
        sbc #$00
        sta hp_hi
        cld
        bcc L5416
        lda location
        beq L53E8
        sta $F3
        sed
        sec
        lda hp_hi
        sbc $F3
        sta hp_hi
        cld
        bcc L5416

L53E8:
        jsr show_stats
        lda #$04
        sta $10
        lda location
        bne L53FB
        lda #$FF
        sta $10
        jsr L6C1F

L53FB:
        lda $DA
        beq L5401
        dec $DA

L5401:
        lda $DB
        beq L5407
        dec $DB

L5407:
        lda $DC
        beq L540D
        dec $DC

L540D:
        lda $D9
        beq L5413
        dec $D9

L5413:
        jmp L50AE

L5416:
        lda #$00
        sta hp_hi
        sta hp_lo
        sta food_hi
        sta food_lo
        sta food_fraction
        sta exp_hi
        sta exp_lo
        sta gold_hi
        sta gold_lo
        jsr show_stats
        jsr print_inline
        .byte $8D,$8D,$8D,$00
        jsr print_name
        jsr print_inline
        high_text " IS DEAD!"
        .byte $8D,$00

L544E:
        jmp L544E

; Scan backwards for a free slot. $4E2A selects the encounter by its lowest set bit.
; Check the underlying tile before installing the new map cell and hit points.
try_spawn:
        ldx #$1F

find_free_slot:
        lda object_tile,x
        beq roll_spawn
        dex
        bne find_free_slot
        jmp L5387

roll_spawn:
        stx $F0
        jsr random_byte
        cmp #$3F
        bcc L546A
        jmp L5387

L546A:
        ldx $F0
        sta object_x,x
        sta $F4
        jsr random_byte
        and #$3F
        bcc L547B
        jmp L5387

L547B:
        ldx $F0
        sta object_y,x
        sta $F5
        jsr map_cell
        ldx $F0
        sta under_tile,x
        inc $4E2A
        lda $4E2A
        lsr a
        bcs L54AB
        lsr a
        bcs L54C1
        lsr a
        bcs L54D7
        lsr a
        bcs L54ED
        lsr a
        bcs L5512
        lsr a
        bcs L5509
        lsr a
        bcs L550C
        lsr a
        bcs L550F
        jmp L556A

L54AB:
        lda under_tile,x
        cmp #$08
        bne L5503
        lda #$30
        sta ($06),y
        sta object_tile,x
        lda #$10
        sta object_hp,x
        jmp L5387

L54C1:
        lda under_tile,x
        cmp #$08
        bne L5503
        lda #$FC
        sta ($06),y
        sta object_tile,x
        lda #$20
        sta object_hp,x
        jmp L5387

L54D7:
        lda under_tile,x
        cmp #$08
        bne L5503
        lda #$34
        sta ($06),y
        sta object_tile,x
        lda #$40
        sta object_hp,x
        jmp L5387

L54ED:
        lda under_tile,x
        cmp #$00
        bne L5503
        lda #$2C
        sta ($06),y
        sta object_tile,x
        lda #$40
        sta object_hp,x
        jmp L5387

L5503:
        dec $4E2A
        jmp L5387

L5509:
        jmp L5528

L550C:
        jmp L553E

L550F:
        jmp L5554

L5512:
        lda under_tile,x
        cmp #$08
        bne L5503
        lda #$F0
        sta ($06),y
        sta object_tile,x
        lda #$80
        sta object_hp,x
        jmp L5387

L5528:
        lda under_tile,x
        cmp #$00
        bne L5503
        lda #$48
        sta ($06),y
        sta object_tile,x
        lda #$A0
        sta object_hp,x
        jmp L5387

L553E:
        lda under_tile,x
        cmp #$08
        bne L5503
        lda #$38
        sta ($06),y
        sta object_tile,x
        lda #$C0
        sta object_hp,x
        jmp L5387

L5554:
        lda under_tile,x
        cmp #$08
        bne L5503
        lda #$F8
        sta ($06),y
        sta object_tile,x
        lda #$E0
        sta object_hp,x
        jmp L5387

L556A:
        lda under_tile,x
        cmp #$08
        bne L5503
        lda #$3C
        sta ($06),y
        sta object_tile,x
        lda #$FF
        sta object_hp,x
        jmp L5387

paralyze_legs:
        jsr print_inline
        high_text "Legs paralyzed!"
        .byte $0D,$00
        jsr invert_view
        jsr sound_30
        jsr invert_view
        lda $4EA3
        beq L55C6
        jsr random_byte
        cmp #$40
        bcc L55C6
        jsr print_inline
        high_text "Saved by magical boots!"
        .byte $8D
        .byte $00
        rts

L55C6:
        jsr random_byte
        and #$0F
        sta $DA
        rts

paralyze_arms:
        jsr print_inline
        high_text "Arms paralyzed!"
        .byte $0D,$00
        jsr invert_view
        jsr sound_30
        jsr invert_view
        lda $4EA4
        beq L5614
        jsr random_byte
        cmp #$40
        bcc L5614
        jsr print_inline
        high_text "Saved by magical cloak!"
        .byte $8D
        .byte $00
        rts

L5614:
        jsr random_byte
        and #$0F
        sta $DB
        rts

magic_missile:
        jsr print_inline
        high_text "MAGIC MISSILE!"
        .byte $0D,$00
        jsr invert_view
        jsr sound_30
        jsr invert_view
        inc $F1
        inc $F1
        inc $F2
        inc $F2
        clc
        lda $F3
        adc #$40
        sta $F3
        rts

sleep_spell:
        jsr print_inline
        high_text "SLEEP SPELL!"
        .byte $0D,$00
        jsr invert_view
        jsr sound_30
        jsr invert_view
        lda $4EAE
        beq L5682
        jsr random_byte
        cmp #$40
        bcc L5682
        jsr print_inline
        high_text "Saved by Idol!"
        .byte $8D,$00
        rts

L5682:
        jsr random_byte
        and #$0F
        sta $DC
        rts

minax_attack:
        jsr print_inline
        high_text "Minax cries: DIE FOOL!"
        .byte $8D,$00
        lda #$00
        sta $17
        sta $18
        jsr flash_direction
        jsr sound_27
        jsr flash_direction
        sed
        sec
        lda hp_hi
        sbc #$01
        sta hp_hi
        cld
        bcs L56C6
        bcs L56C6
        jmp L5416

L56C6:
        rts

L56C7:
        jsr random_byte
        cmp #$40
        bcc L56CF
        rts

L56CF:
        jsr random_byte
        and #$0F
        tax
        lda $4EA0,x
        beq L5702
        sed
        sec
        lda $4EA0,x
        sbc #$01
        sta $4EA0,x
        cld
        jsr print_inline
        high_text "A thief stole something!"
        .byte $8D,$00

L5702:
        rts

L5703:
        ldx #$1F

L5705:
        stx $F6
        lda object_tile,x
        beq L571E
        lda object_action,x
        beq L571E
        bmi L571E
        cmp #$03
        bcs L5753
        cmp #$02
        beq L574A
        jmp L5750

L571E:
        lda object_tile,x
        cmp #$40
        bne L5742
        lda object_x,x
        sec
        sbc world_x
        jsr absolute_value
        cmp #$04
        bcs L5742
        lda object_y,x
        sec
        sbc world_y
        jsr absolute_value
        cmp #$04
        bcs L5742
        jsr minax_attack

L5742:
        ldx $F6
        dex
        bpl L5705
        jmp L5387

L574A:
        jsr object_direction
        jmp L6613

L5750:
        jmp nearby_check

L5753:
        ldx $F6
        lda target_x,x
        sta $17
        lda target_y,x
        sta $18
        jsr random_byte
        cmp #$40
        bcs L5780
        jsr random_byte
        jsr sign
        ldx $F6
        sta target_x,x
        sta $17
        jsr random_byte
        jsr sign
        ldx $F6
        sta target_y,x
        sta $18

L5780:
        ldx $F6
        clc
        lda object_x,x
        adc $17
        and #$3F
        sta $F4
        cmp #$04
        bcs L5793
        jmp L571E

L5793:
        cmp #$3C
        bcc L579A
        jmp L571E

L579A:
        cmp world_x
        bne L57A1
        jmp L571E

L57A1:
        clc
        lda object_y,x
        adc $18
        and #$3F
        sta $F5
        cmp #$04
        bcs L57B2
        jmp L571E

L57B2:
        cmp #$3C
        bcc L57B9
        jmp L571E

L57B9:
        cmp world_y
        bne L57C0
        jmp L571E

L57C0:
        jsr map_cell
        cmp #$70
        beq L57CE
        cmp #$08
        beq L57CE
        jmp L571E

L57CE:
        ldx $F6
        jmp L66C5

L57D3:
        lda location
        bne L57D9
        rts

L57D9:
        ldx #$07
        lda #$01

L57DD:
        sta object_action,x
        dex
        bpl L57DD
        ldx $F1
        sta object_action,x
        rts

L57E9:
        jsr L5A66
        ldx #$1F
        stx $F0

L57F0:
        lda object_tile,x
        bne L57FE

L57F5:
        dec $F0
        ldx $F0
        bne L57F0
        jmp check_light

L57FE:
        ldx $F0
        jsr L5AD2
        lda object_hp,x
        cmp #$0F
        bcs L5818
        sec
        lda #$00
        sbc $17
        sta $17
        sec
        lda #$00
        sbc $18
        sta $18

L5818:
        lda $17
        beq L5843
        clc
        adc object_x,x
        sta $F4
        lda object_y,x
        sta $F5
        lda $F4
        cmp world_x
        bne L5836
        lda $F5
        cmp world_y
        bne L5836
        jmp L5943

L5836:
        jsr L5A45
        beq L5871
        cmp #$FF
        beq L5843
        and #$7F
        bne L5871

L5843:
        lda $18
        beq L586E
        clc
        adc object_y,x
        sta $F5
        lda object_x,x
        sta $F4
        lda $F4
        cmp world_x
        bne L5861
        lda $F5
        cmp world_y
        bne L5861
        jmp L5943

L5861:
        jsr L5A45
        beq L5871
        cmp #$FF
        beq L586E
        and #$7F
        bne L5871

L586E:
        jmp L57F5

L5871:
        jsr actor_floor_cell
        and #$07
        beq L587B
        jmp L57F5

L587B:
        lda $F4
        sta target_x,x
        lda $F5
        sta target_y,x
        lda object_x,x
        sta $F4
        lda object_y,x
        sta $F5
        jsr actor_floor_cell
        lda ($06),y
        and #$F0
        sta ($06),y
        lda target_x,x
        sta $F4
        sta object_x,x
        lda target_y,x
        sta $F5
        sta object_y,x
        jsr actor_floor_cell
        lda ($06),y
        ora object_tile,x
        sta ($06),y
        jmp L57F5

check_light:
        lda $FB
        bne L58CE
        jsr L58F7
        jsr print_inline
        high_text "IT'S DARK!"
        .byte $8D,$00
        jmp refresh_dungeon

L58CE:
        dec $FB
        bne refresh_dungeon
        jsr print_inline
        high_text "Torch burned out!"
        .byte $87,$8D,$00

refresh_dungeon:
        jsr $8900
        lda #$10
        jsr L5920
        jsr show_stats
        jmp L50AE

L58F7:
        txa
        pha
        tya
        pha
        ldx #$01

L58FD:
        lda $4733,x
        clc
        adc #$01
        sta $5911
        lda $47F3,x
        sta $5912
        ldy #$25
        lda #$00

L5910:
        sta $FFFF,y
        dey
        bpl L5910
        inx
        cpx #$91
        bcc L58FD
        pla
        tay
        pla
        tax
        rts

L5920:
        sta $F1
        sed
        sec
        lda food_fraction
        sbc $F1
        sta food_fraction
        lda food_lo
        sbc #$00
        sta food_lo
        lda food_hi
        sbc #$00
        sta food_hi
        cld
        bcs L5942
        jmp L5416

L5942:
        rts

L5943:
        jsr random_byte
        cmp #$40
        bcs L596E
        ldx $F0
        lda $F6
        cmp under_tile,x
        beq L5956
        jmp L57F5

L5956:
        lda object_tile,x
        cmp #$02
        bne L5960
        jmp L59C1

L5960:
        cmp #$05
        bne L5967
        jmp L59EA

L5967:
        cmp #$07
        bne L596E
        jmp L5A1D

L596E:
        ldx $F0
        lda $F6
        cmp under_tile,x
        beq L597A
        jmp L57F5

L597A:
        jsr sound_1b
        jsr random_byte
        bmi L5989
        and #$07
        cmp $4E2C
        bcs L598C

L5989:
        jmp L57F5

L598C:
        jsr invert_view
        jsr sound_27
        jsr invert_view
        jsr random_byte
        and #$77
        sta $F1
        lda $F6
        asl a
        asl a
        and #$77
        sed
        adc $F1
        sta $F1
        sec
        lda hp_lo
        sbc $F1
        sta hp_lo
        lda hp_hi
        sbc #$00
        sta hp_hi
        cld
        bcs L59BE
        jmp L5416

L59BE:
        jmp L57F5

L59C1:
        lda $FB
        beq L59E7
        jsr print_inline
        high_text "Your torch is blown out!"
        .byte $87,$8D,$00
        lda #$00
        sta $FB

L59E7:
        jmp L57F5

L59EA:
        jsr print_inline
        high_text "A gremlin stole some food!"
        .byte $87,$8D,$00
        sed
        sec
        lda food_hi
        sbc #$01
        sta food_hi
        cld
        bcc L5A1A
        jmp L57F5

L5A1A:
        jmp L5416

L5A1D:
        jsr print_inline
        high_text "You feel a strong magic!"
        .byte $87,$8D,$00
        jsr random_byte
        and #$07
        sta $DC
        jmp L57F5

L5A45:
        lda $F6
        cmp under_tile,x
        beq actor_floor_cell
        lda #$FF
        rts

; In a dungeon the $4D80 column holds a floor number. Return A and a writable pointer in $06/07.
actor_floor_cell:
        lda under_tile,x

indexed_floor_cell:
        clc
        adc #$10
        sta $07
        lda $F5
        asl a
        asl a
        asl a
        asl a
        adc $F4
        sta $06
        ldy #$00
        lda ($06),y
        rts

L5A66:
        ldx #$1F

L5A68:
        stx $F0
        lda object_tile,x
        beq L5A75

L5A6F:
        ldx $F0
        dex
        bne L5A68
        rts

L5A75:
        jsr random_byte
        ldx $F0
        and #$07
        asl a
        ora #$01
        sta object_x,x
        sta $F4
        jsr random_byte
        ldx $F0
        and #$07
        asl a
        ora #$01
        sta object_y,x
        sta $F5
        txa
        lsr a
        sta under_tile,x
        jsr actor_floor_cell
        bne L5A6F
        jsr random_byte
        ldx $F0
        and #$07
        cmp #$07
        beq L5AB0
        asl a
        cmp under_tile,x
        beq L5AB3
        bcc L5AB3

L5AB0:
        jmp L5A6F

L5AB3:
        lsr a
        adc #$01
        sta object_tile,x
        asl a
        adc under_tile,x
        asl a
        asl a
        asl a
        ora #$10
        sta object_hp,x
        jsr actor_floor_cell
        lda ($06),y
        ora object_tile,x
        sta ($06),y
        jmp L5A6F

L5AD2:
        lda world_x
        sec
        sbc object_x,x
        jsr sign
        sta $17
        lda world_y
        sec
        sbc object_y,x
        jsr sign
        sta $18
        rts

; A is a one-based message number. Skip NUL boundaries at $4F00 and print to the next zero.
say_line:
        tay
        lda #$00
        sta $FC
        lda #$4F
        sta $FD
        ldx #$00

scan_message:
        lda ($FC,x)
        beq L5AFE

L5AF8:
        jsr L5B12
        jmp scan_message

L5AFE:
        dey
        beq L5B04
        jmp L5AF8

L5B04:
        jsr L5B12
        lda ($FC,x)
        beq L5B11
        jsr put_char
        jmp L5B04

L5B11:
        rts

L5B12:
        lda $FC
        clc
        adc #$01
        sta $FC
        lda $FD
        adc #$00
        sta $FD
        rts

L5B20:
        lda world_x
        cmp #$20
        bcc L5B2F
        lda world_y
        cmp #$20
        bcc L5B38
        jmp L5B52

L5B2F:
        lda world_y
        cmp #$20
        bcc L5B45
        jmp L5B5F

L5B38:
        lda location
        cmp #$02
        bne L5B42
        jmp L6269

L5B42:
        jmp L5D0E

L5B45:
        lda location
        cmp #$02
        bne L5B4F
        jmp L6387

L5B4F:
        jmp L6029

L5B52:
        lda location
        cmp #$02
        bne L5B5C
        jmp L64A9

L5B5C:
        jmp L5DAF

L5B5F:
        lda location
        cmp #$02
        bne L5B69
        jmp L5B6C

L5B69:
        jmp L5F09

L5B6C:
        jsr print_inline
        high_text "Welcome to the Pub!"
        .byte $0D
        high_text "1-Buy, 2-Tip --- "
        .byte $00
        jsr L6555
        cmp #$01
        beq L5BA3
        cmp #$02
        beq L5BD5
        jmp finish_turn

L5BA3:
        lda #$05
        sta $FD
        lda #$00
        sta $FC
        jsr L6579
        jsr print_inline
        high_text "Here, have a strong one!"
        .byte $0D,$00
        jsr random_byte
        and #$03
        lda #$01
        jmp L5C04

L5BD5:
        jsr print_inline
        high_text "Tip how much? "
        .byte $00
        jsr L6555
        sta $F6
        sta $FD
        lda #$00
        sta $FC
        jsr L6579
        jsr random_byte
        jsr sign
        clc
        adc $F6
        cmp #$0A
        bcc L5C04
        lda #$00

L5C04:
        sta $F6
        jsr print_inline
        high_text "The barkeep says:"
        .byte $0D,$00
        lda $F6
        tay
        iny
        lda #$30
        sta $FC
        lda #$5C
        sta $FD
        ldx #$00
        jsr scan_message
        jmp finish_turn

; NUL-delimited local responses
        .byte $00, $C3, $E1, $F5, $E7, $E8, $AE, $AE, $AE, $00, $C9, $F3  ;   .Caugh....Is
        .byte $EE, $A7, $F4, $A0, $F4, $E8, $E9, $F3, $A0, $E1, $A0, $E7  ;   n't this a g
        .byte $F2, $E5, $E1, $F4, $A0, $E7, $E1, $ED, $E5, $BF, $00, $C8  ;   reat game?.H
        .byte $E8, $ED, $ED, $ED, $ED, $AE, $AE, $AE, $00, $D3, $EF, $ED  ;   hmmmm....Som
        .byte $E5, $A0, $E6, $E9, $E7, $E8, $F4, $E5, $F2, $F3, $A0, $F7  ;   e fighters w
        .byte $E5, $E1, $F2, $A0, $ED, $E1, $E7, $E9, $E3, $A0, $E8, $E5  ;   ear magic he
        .byte $EC, $ED, $F3, $A1, $00, $C1, $F6, $E9, $E1, $F4, $EF, $F2  ;   lms!.Aviator
        .byte $F3, $A0, $F5, $F3, $E5, $A0, $F3, $EB, $F5, $EC, $EC, $A0  ;   s use skull
        .byte $EB, $E5, $F9, $F3, $A1, $00, $D3, $E1, $F9, $EC, $EF, $F2  ;   keys!.Saylor
        .byte $F3, $A0, $F7, $E5, $E1, $F2, $A0, $E2, $EC, $F5, $E5, $A0  ;   s wear blue
        .byte $F4, $E1, $F3, $F3, $EC, $E5, $F3, $A1, $00, $CD, $E1, $E7  ;   tassles!.Mag
        .byte $E5, $F3, $A0, $E3, $E1, $F2, $F2, $F9, $A0, $F7, $E1, $EE  ;   es carry wan
        .byte $E4, $F3, $A0, $EF, $F2, $A0, $F3, $F4, $E1, $E6, $E6, $F3  ;   ds or staffs
        .byte $A1, $00, $C7, $F5, $E1, $F2, $E4, $F3, $A0, $E3, $E1, $F2  ;   !.Guards car
        .byte $F2, $F9, $A0, $EB, $E5, $F9, $F3, $A1, $00, $C1, $EE, $EB  ;   ry keys!.Ank
        .byte $E8, $F3, $A0, $EF, $F0, $E5, $EE, $A0, $F3, $F0, $E1, $E3  ;   hs open spac
        .byte $E5, $A1, $00, $D0, $EC, $E1, $EE, $E5, $F3, $A0, $EE, $E5  ;   e!.Planes ne
        .byte $E5, $E4, $A0, $E2, $F2, $E1, $F3, $F3, $A0, $E2, $F5, $F4  ;   ed brass but
        .byte $F4, $EF, $EE, $F3, $A1, $00  ;   tons!.

L5D0E:
        jsr print_inline
        high_text "The food here costs "
        .byte $00
        lda #$03
        jsr L65C6
        lda $FC
        ldx $FD
        jsr print_ax
        jsr print_inline
        .byte $8D
        high_text "per 100. Want one? "
        .byte $00

L5D4A:
        lda keyboard
        bpl L5D4A
        jsr normalize_key
        cmp #$D9
        beq L5D5F
        jsr print_inline
        high_text "NO"
        .byte $00
        jmp finish_turn

L5D5F:
        jsr print_inline
        high_text "YES,"
        .byte $8D
        high_text "No onions and to go please!"
        .byte $8D,$00
        jsr L6579
        sed
        clc
        lda food_hi
        adc #$01
        sta food_hi
        cld
        jsr print_inline
        high_text "Thank you, come again!"
        .byte $00
        jmp finish_turn

L5DAF:
        lda class_index
        cmp #$01
        beq L5DD6
        jsr print_name
        jsr print_inline
        high_text " you are not a Cleric!"
        .byte $00
        jmp finish_turn

L5DD6:
        jsr print_inline
        high_text "Welcome "
        .byte $00
        lda sex_key
        cmp #$01
        beq L5DF8
        jsr print_inline
        high_text "Brother "
        .byte $00
        jmp L5E03

L5DF8:
        jsr print_inline
        high_text "Sister "
        .byte $00

L5E03:
        jsr print_name
        jsr print_inline
        .byte $8D
        high_text "1-Light, 2-L.D., 3-L.U.,"
        .byte $8D
        high_text "4-Pass 5-Surface, 6-Prayer."
        .byte $8D
        high_text "Thy interest? "
        .byte $00
        jsr L6555
        beq L5E5A
        cmp #$07
        bcs L5E5A
        jmp L5E7A

L5E5A:
        jsr print_inline
        high_text "Follow the Light, friend!"
        .byte $00
        jmp finish_turn

L5E7A:
        sta $F0
        jsr print_inline
        high_text "Five "
        .byte $00
        lda $F0
        clc
        adc #$24
        jsr item_name
        jsr print_inline
        high_text "s for "
        .byte $00
        lda $F0
        jsr L65C6
        lda $FC
        ldx $FD
        jsr print_ax
        jsr print_inline
        .byte $8D
        high_text "Yes, friend? "
        .byte $00

L5EB5:
        lda keyboard
        bpl L5EB5
        jsr normalize_key
        cmp #$D9
        beq L5EDF
        jsr print_inline
        high_text "NO"
        .byte $8D
        high_text "I'm sorry. Good day!"
        .byte $00
        jmp finish_turn

L5EDF:
        jsr print_inline
        high_text "Yes,"
        .byte $8D
        high_text "I will take 5!"
        .byte $00
        jsr L6579
        ldx $F0
        lda $4E80,x
        clc
        sed
        adc #$05
        cld
        sta $4E80,x
        jmp finish_turn

L5F09:
        jsr print_name
        lda class_index
        cmp #$02
        beq L5F31
        jsr print_inline
        high_text ", you are not a wizard!"
        .byte $00
        jmp finish_turn

L5F31:
        jsr print_inline
        high_text " muserref oldum!"
        .byte $8D
        high_text "1-Light, 2-L.D., 3-L.U.,"
        .byte $8D
        high_text "4-M.M., 5-Blink, 6-Kill,"
        .byte $8D
        high_text "Bir iki uc...? "
        .byte $00
        jsr L6555
        beq L5F93
        cmp #$07
        bcs L5F93
        jmp L5FA8

L5F93:
        jsr print_inline
        .byte $8D
        high_text "Ugurla olsun!"
        .byte $00
        jmp finish_turn

L5FA8:
        cmp #$04
        bcc L5FAF
        clc
        adc #$03

L5FAF:
        sta $F0
        jsr print_inline
        high_text "Five "
        .byte $00
        lda $F0
        clc
        adc #$24
        jsr item_name
        jsr print_inline
        high_text "s for "
        .byte $00
        lda $F0
        jsr L65C6
        lda $FC
        ldx $FD
        jsr print_ax
        jsr print_inline
        .byte $8D
        high_text "Lutfen evet? "
        .byte $00

L5FEA:
        lda keyboard
        bpl L5FEA
        jsr normalize_key
        cmp #$D9
        beq L6000
        jsr print_inline
        high_text "NO!"
        .byte $00
        jmp L5F93

L6000:
        jsr print_inline
        high_text "YES"
        .byte $8D,$00
        jsr L6579
        sed
        clc
        ldx $F0
        lda $4E80,x
        adc #$05
        sta $4E80,x
        cld
        jsr print_inline
        high_text "Gule gule!"
        .byte $00
        jmp finish_turn

L6029:
        jsr print_inline
        high_text "Time and travel made me wise,"
        .byte $0D
        high_text "Precious gold, a clue it buys!How much will you pay *100?"
        .byte $00
        jsr L6555
        sta $F0
        sta $FC
        lda #$00
        sta $FD
        jsr L6579
        ldy $F0
        iny
        lda #$A8
        sta $FC
        lda #$60
        sta $FD
        ldx #$00
        jsr scan_message
        jmp finish_turn

L60A5:
        jmp finish_turn

; NUL-delimited clues selected through scan_message
        .byte $00, $C1, $F3, $EB, $A0, $ED, $E5, $A0, $EE, $EF, $A0, $F1  ;   .Ask me no q
        .byte $F5, $E5, $F3, $F4, $E9, $EF, $EE, $F3, $AC, $8D, $C9, $A7  ;   uestions,.I'
        .byte $EC, $EC, $A0, $F4, $E5, $EC, $EC, $A0, $F9, $EF, $F5, $A0  ;   ll tell you
        .byte $EE, $EF, $A0, $EC, $E9, $E5, $F3, $AE, $00, $D4, $E8, $E5  ;   no lies..The
        .byte $A0, $F1, $F5, $E5, $E5, $EE, $A0, $E9, $F3, $A0, $F4, $E8  ;    queen is th
        .byte $E5, $A0, $EB, $E9, $EE, $E7, $8D, $E1, $EE, $E4, $A0, $F4  ;   e king.and t
        .byte $E8, $E5, $A0, $EB, $E9, $EE, $E7, $A0, $E9, $F3, $A0, $E1  ;   he king is a
        .byte $A0, $F3, $F0, $F9, $AE, $00, $D4, $E8, $E5, $A0, $E5, $F6  ;    spy..The ev
        .byte $E9, $EC, $A0, $ED, $E5, $EE, $A0, $E4, $EF, $8D, $E9, $F3  ;   il men do.is
        .byte $A0, $E1, $A0, $E8, $EF, $F2, $F2, $E9, $E2, $EC, $E5, $A0  ;    a horrible
        .byte $F4, $E8, $E9, $EE, $E7, $AE, $AE, $AE, $00, $C2, $F5, $F4  ;   thing....But
        .byte $A0, $E4, $E9, $F3, $F0, $E5, $EC, $EC, $E9, $EE, $E7, $A0  ;    dispelling
        .byte $ED, $E5, $E1, $EE, $F3, $8D, $F4, $E8, $E1, $F4, $A0, $F9  ;   means.that y
        .byte $EF, $F5, $A0, $ED, $F5, $F3, $F4, $A0, $E8, $E1, $F6, $E5  ;   ou must have
        .byte $A0, $F4, $E8, $E5, $A0, $D2, $E9, $EE, $E7, $AE, $00, $CA  ;    the Ring..J
        .byte $F5, $F3, $F4, $A0, $F7, $E8, $E5, $F2, $E5, $A0, $E9, $F4  ;   ust where it
        .byte $A0, $E9, $F3, $AC, $8D, $C9, $A0, $E3, $E1, $EE, $EE, $EF  ;    is,.I canno
        .byte $F4, $A0, $F3, $E1, $F9, $AE, $AE, $AE, $00, $C2, $F5, $F4  ;   t say....But
        .byte $A0, $C9, $A7, $EC, $EC, $A0, $F4, $E5, $EC, $EC, $A0, $F9  ;    I'll tell y
        .byte $EF, $F5, $A0, $F2, $E9, $E7, $E8, $F4, $A0, $EE, $EF, $F7  ;   ou right now
        .byte $AC, $8D, $F4, $E8, $E5, $F2, $E5, $A0, $E9, $F3, $A0, $EE  ;   ,.there is n
        .byte $EF, $A0, $EF, $F4, $E8, $E5, $F2, $A0, $F7, $E1, $F9, $AE  ;   o other way.
        .byte $00, $CE, $EF, $F7, $A0, $C9, $A0, $E8, $E5, $E1, $F2, $A0  ;   .Now I hear
        .byte $E9, $EE, $A0, $E1, $A0, $F4, $EF, $F7, $EE, $8D, $F7, $E8  ;   in a town.wh
        .byte $E5, $F2, $E5, $A0, $F4, $E8, $E5, $A0, $F7, $E1, $F4, $E5  ;   ere the wate
        .byte $F2, $A0, $F2, $F5, $EE, $F3, $A0, $E6, $F2, $E5, $E5, $AE  ;   r runs free.
        .byte $AE, $AE, $00, $D4, $E8, $E5, $F2, $E5, $A0, $E9, $F3, $A0  ;   ...There is
        .byte $E1, $EE, $A0, $EF, $EC, $E4, $A0, $ED, $E1, $EE, $8D, $EC  ;   an old man.l
        .byte $E9, $F6, $E9, $EE, $E7, $A0, $F5, $EE, $E4, $E5, $F2, $A0  ;   iving under
        .byte $E1, $A0, $F4, $F2, $E5, $E5, $AE, $00, $C8, $E5, $A0, $E8  ;   a tree..He h
        .byte $E1, $F3, $A0, $EE, $EF, $F4, $A0, $E1, $A0, $EE, $E1, $ED  ;   as not a nam
        .byte $E5, $AC, $8D, $E2, $F5, $F4, $A0, $E8, $E5, $A0, $E4, $EF  ;   e,.but he do
        .byte $E5, $F3, $A0, $E8, $E1, $F6, $E5, $A0, $E1, $A0, $E3, $EC  ;   es have a cl
        .byte $F5, $E5, $AE, $AE, $AE, $00, $CD, $E1, $F9, $E8, $E1, $F0  ;   ue....Mayhap
        .byte $F3, $A0, $E9, $E6, $A0, $F9, $EF, $F5, $A0, $E6, $E9, $EE  ;   s if you fin
        .byte $E4, $A0, $E8, $E9, $ED, $AC, $8D, $E8, $E5, $A7, $EC, $EC  ;   d him,.he'll
        .byte $A0, $F4, $E5, $EC, $EC, $A0, $E9, $F4, $A0, $F4, $EF, $A0  ;    tell it to
        .byte $F9, $EF, $F5, $A1, $00  ;   you!.

L6269:
        jsr print_inline
        high_text "      Ye Armour Shoppe:"
        .byte $0D
        high_text "1-Cloth, 2-Leather, 3-Chain,"
        .byte $0D
        high_text "4-Plate, 5-Reflect, 6-Power,"
        .byte $0D
        high_text "Your interest? "
        .byte $00
        jsr L6555
        beq L62DA
        cmp #$07
        bcs L62DA
        jmp L62F8

L62DA:
        jsr print_inline
        high_text "Thanks for coming by..."
        .byte $00
        jmp finish_turn

L62F8:
        sta $F0
        jsr print_inline
        high_text "Ah! Yes! "
        .byte $00
        lda $F0
        clc
        adc #$1D
        jsr item_name
        jsr print_inline
        .byte $0D
        high_text "For you, only "
        .byte $00
        lda $F0
        asl a
        jsr L65C6
        lda $FC
        ldx $FD
        jsr print_ax
        jsr print_inline
        high_text "!"
        .byte $0D
        high_text "How 'bout it? "
        .byte $00

L6343:
        lda keyboard
        bpl L6343
        jsr normalize_key
        sta $F2
        jsr put_char
        lda #$8D
        jsr put_char
        lda $F2
        cmp #$D9
        beq L636B
        jsr print_inline
        high_text "Oh, well."
        .byte $00
        jmp finish_turn

L636B:
        jsr L6579
        jsr print_inline
        high_text "SOLD!"
        .byte $00
        ldx $F0
        lda $4E60,x
        sed
        clc
        adc #$01
        cld
        sta $4E60,x
        jmp finish_turn

L6387:
        jsr print_inline
        high_text "   Ye Weapons Shoppe:"
        .byte $0D
        high_text "1-Da, 2-Ma, 3-Ax, 4-Bo,"
        .byte $0D
        high_text "5-Sw, 6-Gr, 7-Li, 8-Ph."
        .byte $0D
        high_text "Your interest? "
        .byte $00
        jsr L6555
        beq L63EC
        cmp #$09
        beq L63EC
        jmp L640A

L63EC:
        jsr print_inline
        high_text "Thanks for coming by..."
        .byte $00
        jmp finish_turn

L640A:
        sta $F0
        jsr print_inline
        high_text "Ah, yes! A"
        .byte $00
        lda $F0
        cmp #$03
        bne L6425
        lda #$EE
        jsr put_char

L6425:
        lda #$A0
        jsr put_char
        lda $F0
        clc
        adc #$13
        jsr item_name
        jsr print_inline
        .byte $0D
        high_text "For you, only "
        .byte $00
        lda $F0
        jsr L65C6
        lda $FC
        ldx $FD
        jsr print_ax
        jsr print_inline
        high_text "!"
        .byte $0D
        high_text "How 'bout it? "
        .byte $00

L6465:
        lda keyboard
        bpl L6465
        jsr normalize_key
        sta $F2
        jsr put_char
        lda #$8D
        jsr put_char
        lda $F2
        cmp #$D9
        beq L648D
        jsr print_inline
        high_text "Oh, well."
        .byte $00
        jmp finish_turn

L648D:
        jsr L6579
        jsr print_inline
        high_text "SOLD!"
        .byte $00
        ldx $F0
        lda $4E40,x
        sed
        clc
        adc #$01
        cld
        sta $4E40,x
        jmp finish_turn

L64A9:
        jsr print_inline
        high_text "Welcome, to the Transport"
        .byte $0D
        high_text "Shoppe! I sell you horse "
        .byte $00
        lda #$04
        jsr L65C6
        lda $FC
        ldx $FD
        jsr print_ax
        jsr print_inline
        .byte $0D
        high_text "gold, deal, ok? --- "
        .byte $00

L6505:
        lda keyboard
        bpl L6505
        jsr normalize_key
        pha
        jsr put_char
        lda #$8D
        jsr put_char
        pla
        bit strobe
        cmp #$D9
        beq L6536
        jsr print_inline
        .byte $0D
        high_text "O.K. bye then..."
        .byte $00
        jmp finish_turn

L6536:
        jsr L6579
        jsr print_inline
        .byte $8D
        high_text "Ride swiftly!"
        .byte $00
        lda #$22
        sta avatar_tile
        jmp finish_turn

L6552:
        jmp finish_turn

L6555:
        lda keyboard
        bpl L6555
        jsr normalize_key
        cmp #$B0
        bcc L6555
        cmp #$BA
        bcs L6555
        sec
        sbc #$B0
        tax
        clc
        adc #$B0
        jsr put_char
        lda #$8D
        jsr put_char
        bit strobe
        txa
        rts

L6579:
        sed
        sec
        lda gold_lo
        sbc $FD
        sta gold_lo
        lda gold_hi
        sbc $FC
        sta gold_hi
        bcs L65C2
        clc
        lda gold_lo
        adc $FD
        sta gold_lo
        lda gold_hi
        adc $FC
        sta gold_hi
        cld
        pla
        pla
        jsr print_inline
        high_text "YOU DON'T HAVE THAT MUCH!"
        .byte $87,$00
        jmp finish_turn

L65C2:
        cld
        lda #$00
        rts

L65C6:
        clc
        adc #$08
        sta $F1
        lda #$00
        sta $FC
        sta $FA
        lda #$04
        sta $FD
        sta $FB
        lda intelligence
        adc charisma
        bcc L65E1
        lda #$99

L65E1:
        ldy #$00

L65E3:
        iny
        lsr a
        bne L65E3
        lda $F1
        sty $F1
        sec
        sbc $F1
        tax
        bne L65F2
        inx

L65F2:
        cpx #$10
        bcc L65F8
        ldx #$0F

L65F8:
        sed

L65F9:
        clc
        lda $FB
        adc $FD
        ldy $FD
        sty $FB
        sta $FD
        lda $FA
        adc $FC
        ldy $FC
        sty $FA
        sta $FC
        dex
        bne L65F9
        cld
        rts

L6613:
        lda object_hp,x
        cmp #$10
        bcs L661D
        inc object_hp,x

L661D:
        clc
        lda object_x,x
        adc $17
        and #$3F
        sta $F4
        clc
        lda object_y,x
        adc $18
        and #$3F
        sta $F5
        jsr map_cell
        jsr L6672
        bne L663C
        jmp L66C5

L663C:
        lda $18
        beq L6650
        lda object_x,x
        sta $F4
        jsr map_cell
        jsr L6672
        bne L6650
        jmp L66C5

L6650:
        clc
        lda object_x,x
        adc $17
        and #$3F
        sta $F4
        lda object_y,x
        sta $F5
        jsr map_cell
        jsr L6672
        beq L66C5

L6667:
        lda location
        beq L666F
        jmp L571E

L666F:
        jmp next_object

L6672:
        sta $F0
        lda $D9
        beq L667B
        jmp L66C2

L667B:
        lda object_tile,x
        cmp #$2C
        beq L66A9
        cmp #$48
        beq L66A9
        cmp #$78
        bcs L6690
        lda $F0
        cmp #$5C
        beq L66B2

L6690:
        lda $F0
        cmp #$10
        beq L66C2
        cmp #$04
        beq L66C2
        cmp #$00
        beq L66C2
        cmp #$14
        bcc L66B2
        cmp #$70
        beq L66B2
        jmp L66C2

L66A9:
        lda $F0
        cmp #$00
        bne L66C2
        jmp L66B2

L66B2:
        lda location
        beq L66BF
        lda $F4
        beq L66C2
        lda $F5
        beq L66C2

L66BF:
        lda #$00
        rts

L66C2:
        lda #$FF
        rts

L66C5:
        lda world_x
        cmp $F4
        bne L66D4
        lda world_y
        cmp $F5
        bne L66D4
        jmp L6667

L66D4:
        lda $F4
        sta $FC
        lda $F5
        sta $FD
        lda object_x,x
        sta $F4
        lda object_y,x
        sta $F5
        jsr map_cell
        lda under_tile,x
        ldy #$00
        sta ($06),y
        lda $FC
        sta $F4
        sta object_x,x
        lda $FD
        sta $F5
        sta object_y,x
        jsr map_cell
        sta under_tile,x
        lda object_tile,x
        sta ($06),y
        lda location
        beq L6711
        jmp L571E

L6711:
        jmp next_object

L6714:
        jsr print_inline
        .byte $87
        high_text "-Illegal command!"
        .byte $00
        jmp finish_turn

L672D:
        jmp L5416

; Form both suffixes from region and location. The two F placeholders are writable.
load_area:
        clc
        lda region
        adc #$30
        sta $674F
        sta $675A
        lda location
        adc #$30
        sta $6750
        sta $675B
        jsr load_file
        .byte "M/AP.FF",0
        jsr load_file
        .byte "M/ON.FF",0
        rts

; Use the same suffix for the TLK page, at its catalog address $4F00.
load_dialogue:
        clc
        lda region
        adc #$30
        sta $6776
        lda location
        adc #$30
        sta $6777
        jsr load_file
        .byte "TLK.FF",0
        rts

; Skip off-world saves. Copy coordinates, then write map, object arrays and player in order.
save_area:
        lda planet
        beq L6780
        rts

L6780:
        clc
        lda region
        adc #$30
        sta $67AD
        sta $67BC
        lda location
        adc #$30
        sta $67AE
        sta $67BD
        lda world_x
        sta saved_x
        lda world_y
        sta saved_y
        jsr write_file
        .word $1000
        .word $1000
        .byte "M/AP.FF",0
        jsr write_file
        .word $4D00
        .word $0100
        .byte "M/ON.FF",0
        jsr write_file
        .word $4E00
        .word $0100
        .byte "PLAYER",0
        rts

read_direction:
        lda #$00
        sta $F0
        sta $F1
        sta $17
        sta $18

wait_direction:
        lda keyboard
        bmi L6805
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        inc $F0
        bne wait_direction
        inc $F1
        bne wait_direction
        pla
        pla
        jsr print_inline
        .byte $87
        high_text "Pass"
        .byte $00
        jmp finish_turn

L6805:
        jsr normalize_key
        cmp #$8D
        beq L681B
        cmp #$AF
        beq L6827
        cmp #$95
        beq L6833
        cmp #$88
        beq L683E
        jmp wait_direction

L681B:
        jsr print_inline
        high_text "North"
        .byte $00
        dec $18
        rts

L6827:
        jsr print_inline
        high_text "South"
        .byte $00
        inc $18
        rts

L6833:
        jsr print_inline
        high_text "East"
        .byte $00
        inc $17
        rts

L683E:
        jsr print_inline
        high_text "West"
        .byte $00
        dec $17
        rts

L6849:
        ldx #$2E

L684B:
        lda $0800,x
        sta $F1
        lda $0880,x
        sta $F0
        lda $F1
        sta $0880,x
        lda $0900,x
        sta $F1
        lda $F0
        sta $0900,x
        lda $0980,x
        sta $F0
        lda $F1
        sta $0980,x
        lda $0A00,x
        sta $F1
        lda $F0
        sta $0A00,x
        lda $0A80,x
        sta $F0
        lda $F1
        sta $0A80,x
        lda $0B00,x
        sta $F1
        lda $F0
        sta $0B00,x
        lda $0B80,x
        sta $F0
        lda $F1
        sta $0B80,x
        lda $0C00,x
        sta $F1
        lda $F0
        sta $0C00,x
        lda $0C80,x
        sta $F0
        lda $F1
        sta $0C80,x
        lda $0D00,x
        sta $F1
        lda $F0
        sta $0D00,x
        lda $0D80,x
        sta $F0
        lda $F1
        sta $0D80,x
        lda $0E00,x
        sta $F1
        lda $F0
        sta $0E00,x
        lda $0E80,x
        sta $F0
        lda $F1
        sta $0E80,x
        lda $0F00,x
        sta $F1
        lda $F0
        sta $0F00,x
        lda $0F80,x
        sta $F0
        lda $F1
        sta $0F80,x
        lda $F0
        sta $0800,x
        inx
        cpx #$30
        bcs L68F3
        jmp L684B

L68F3:
        rts

L68F4:
        ldx #$00

L68F6:
        lda $0800,x
        sta $F1
        lda $0880,x
        sta $F0
        lda $F1
        sta $0880,x
        lda $0900,x
        sta $F1
        lda $F0
        sta $0900,x
        lda $0980,x
        sta $F0
        lda $F1
        sta $0980,x
        lda $0A00,x
        sta $F1
        lda $F0
        sta $0A00,x
        lda $0A80,x
        sta $F0
        lda $F1
        sta $0A80,x
        lda $0B00,x
        sta $F1
        lda $F0
        sta $0B00,x
        lda $0B80,x
        sta $F0
        lda $F1
        sta $0B80,x
        lda $0C00,x
        sta $F1
        lda $F0
        sta $0C00,x
        lda $0C80,x
        sta $F0
        lda $F1
        sta $0C80,x
        lda $0D00,x
        sta $F1
        lda $F0
        sta $0D00,x
        lda $0D80,x
        sta $F0
        lda $F1
        sta $0D80,x
        lda $0E00,x
        sta $F1
        lda $F0
        sta $0E00,x
        lda $0E80,x
        sta $F0
        lda $F1
        sta $0E80,x
        lda $0F00,x
        sta $F1
        lda $F0
        sta $0F00,x
        lda $0F80,x
        sta $F0
        lda $F1
        sta $0F80,x
        lda $F0
        sta $0800,x
        inx
        cpx #$02
        bcs L699E
        jmp L68F6

L699E:
        rts

; Add $17/18 direction to current location. Scan active slots backwards, return X=0 on miss.
find_object:
        clc
        lda world_x
        adc $17
        sta $F4
        clc
        lda world_y
        adc $18
        sta $F5
        ldx #$1F

check_slot:
        lda object_tile,x
        beq previous_slot
        lda object_x,x
        cmp $F4
        bne previous_slot
        lda object_y,x
        cmp $F5
        bne previous_slot
        rts

previous_slot:
        dex
        bne check_slot
        rts

; A is the cached destination. Leaving a bounded map restores saved coordinates
; and reloads the outer area. On ordinary terrain the caller tests A for zero.
test_terrain:
        sta $FA
        lda location
        beq check_cell
        lda world_x
        cmp #$40
        bcs leave_location
        lda world_y
        cmp #$40
        bcs leave_location
        jmp check_cell

leave_location:
        lda saved_x
        sta world_x
        lda saved_y
        sta world_y
        lda #$00
        sta location
        jsr load_area
        lda planet
        beq L6A08
        lda $4E34
        sta $F4
        lda $4E35
        sta $F5
        jsr map_cell
        lda #$50
        sta ($06),y
        jmp finish_turn

L6A08:
        jsr write_file
        .word $4E00
        .word $0100
        .byte "PLAYER",0
        jmp finish_turn

check_cell:
        lda $FA
        and #$7F
        cmp #$02
        bne L6A39
        sed
        sec
        lda hp_lo
        sbc #$05
        sta hp_lo
        lda hp_hi
        sbc #$00
        sta hp_hi
        cld
        bcs L6A39
        jmp L5416

L6A39:
        cmp #$2E
        bne L6AA2
        lda $4EA0
        beq L6A66
        jsr print_inline
        .byte $8D
        high_text "Ring protects from field!"
        .byte $00
        jsr sound_27
        jmp L6AA2

L6A66:
        jsr print_inline
        .byte $8D
        high_text "FIELD CAUSES 1000 DAMAGE!"
        .byte $00
        lda #$00
        sta $17
        sta $18
        jsr flash_direction
        jsr sound_27
        jsr flash_direction
        sed
        lda hp_hi
        sbc #$10
        sta hp_hi
        cld
        bcs L6AA2
        jmp L5416

L6AA2:
        lda $DA
        beq L6ABA
        jsr print_inline
        high_text "--Paralyzed!"
        .byte $0D,$00
        lda #$FF
        rts

L6ABA:
        lda avatar_tile
        cmp #$28
        bne L6AC3
        jmp L6B4F

L6AC3:
        cmp #$26
        bne L6ACA
        jmp L6B59

L6ACA:
        cmp #$24
        bne L6AD1
        jmp L6B6B

L6AD1:
        cmp #$22
        bne L6AE5
        jsr sound_21
        ldx #$FF

L6ADA:
        ldy #$20

L6ADC:
        dey
        bne L6ADC
        dex
        bne L6ADA
        jmp L6B78

L6AE5:
        jsr sound_21
        ldx #$FF

L6AEA:
        ldy #$20

L6AEC:
        dey
        bne L6AEC
        dex
        bne L6AEA
        jsr sound_21
        sed
        sec
        lda food_fraction
        sbc #$19
        sta food_fraction
        lda food_lo
        sbc #$00
        sta food_lo
        lda food_hi
        sbc #$00
        sta food_hi
        cld
        bcs L6B15
        jmp L672D

L6B15:
        lda $FA
        and #$7F
        cmp #$60
        bne L6B20
        jmp L6BBD

L6B20:
        cmp #$00
        beq L6B53
        cmp #$08
        beq L6B53
        cmp #$22
        beq L6B56
        cmp #$24
        beq L6B56
        cmp #$26
        beq L6B56
        cmp #$28
        beq L6B56
        cmp #$2A
        beq L6B56
        cmp #$2C
        beq L6B56
        cmp #$2E
        beq L6B56
        cmp #$38
        beq L6B56
        cmp #$16
        bcs L6B53
        jmp L6B56

L6B4F:
        jsr L6B53
        rts

L6B53:
        lda #$FF
        rts

L6B56:
        jmp L6BAE

L6B59:
        jsr L6B78
        cmp #$FF
        beq L6B53
        lda $FA
        and #$7F
        cmp #$06
        beq L6B53
        jmp L6B56

L6B6B:
        lda $FA
        cmp #$00
        beq L6B56
        cmp #$80
        beq L6B56
        jmp L6B53

L6B78:
        sed
        sec
        lda food_fraction
        sbc #$19
        sta food_fraction
        lda food_lo
        sbc #$00
        sta food_lo
        lda food_hi
        sbc #$00
        sta food_hi
        cld
        bcs L6B98
        jmp L672D

L6B98:
        jsr L6AE5
        cmp #$FF
        beq L6B53
        lda $FA
        and #$7F
        cmp #$02
        beq L6B53
        cmp #$60
        beq L6B53
        jmp L6B56

L6BAE:
        lda world_x
        and #$3F
        sta world_x
        lda world_y
        and #$3F
        sta world_y
        lda #$00
        rts

L6BBD:
        lda avatar_tile
        sta $F0
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        jsr map_cell
        lda $4E3A
        sta ($06),y
        clc
        lsr a
        sta avatar_tile
        jsr update_view
        lda $F0
        sta avatar_tile
        jsr sound_2a
        lda world_x
        sta saved_x
        lda world_y
        sta saved_y
        jsr save_area
        lda $4E38
        lsr a
        cmp region
        bcc L6BF8
        clc
        adc #$01

L6BF8:
        sta region
        jsr load_area
        clc
        lda region
        asl a
        asl a
        asl a
        adc $4E38
        tax
        lda gate_positions,x
        sta world_x
        inx
        lda gate_positions,x
        sta world_y
        jsr update_view
        jsr sound_2a
        pla
        pla
        jmp finish_turn

L6C1F:
        lda planet
        beq L6C25
        rts

L6C25:
        dec $4E39
        beq L6C2B
        rts

L6C2B:
        clc
        lda region
        asl a
        asl a
        asl a
        sta $F0
        adc $4E38
        tax
        lda gate_positions,x
        sta $F4
        inx
        lda gate_positions,x
        sta $F5
        jsr map_cell
        cmp #$C0
        bne L6C51
        ldy #$00
        lda $4E3A
        sta ($06),y

L6C51:
        lda #$08
        sta $4E39
        inc $4E38
        inc $4E38
        lda $4E38
        and #$07
        sta $4E38
        clc
        adc $F0
        tax
        lda gate_positions,x
        sta $F4
        inx
        lda gate_positions,x
        sta $F5
        jsr map_cell
        cmp #$14
        bcc L6C7B
        rts

L6C7B:
        sta $4E3A
        ldy #$00
        lda #$C0
        sta ($06),y
        lda $F4
        ldx $F5
        rts

gate_positions:
; time gate destinations, four x/y pairs per era
        .byte $1D, $38, $1F, $38, $21, $38, $23, $38, $22, $08, $2F, $1C  ;   .8.8!8#8"./.
        .byte $24, $38, $14, $25, $10, $10, $30, $18, $2A, $18, $13, $34  ;   $8.%..0.*..4
        .byte $38, $34, $1C, $0C, $21, $17, $14, $34, center_tile, $17, $32, $22  ;   84..!..4..2"
        .byte $34, $18, $08, $0B  ;   4...

dungeon_loop:
        lda $DC
        beq L6CD5
        jsr print_inline
        high_text "Cmd: "
        .byte $00
        lda #$14
        sta $FC

L6CC2:
        jsr print_inline
        high_text "Z"
        .byte $00
        ldx #$FF

L6CC9:
        dex
        bne L6CC9
        dec $FC
        bne L6CC2
        dec $DC
        jmp finish_turn

L6CD5:
        jsr print_inline
        high_text "Cmd: "
        .byte $00
        ldx #$FF
        ldy #$FF

L6CE2:
        lda keyboard
        bmi L6D04
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        pha
        pla
        dex
        bne L6CE2
        dey
        bne L6CE2
        jsr print_inline
        high_text "Pass"
        .byte $00
        jmp finish_turn

L6D04:
        jsr normalize_key
        cmp #$8D
        bne L6D0E
        jmp L6D2D

L6D0E:
        cmp #$88
        bne L6D15
        jmp L6DDF

L6D15:
        cmp #$95
        bne L6D1C
        jmp L6E05

L6D1C:
        cmp #$AF
        bne L6D23
        jmp L6E2C

L6D23:
        cmp #$A0
        bne L6D2A
        jmp L6E63

L6D2A:
        jmp L51FD

L6D2D:
        jsr print_inline
        high_text "Advance"
        .byte $00
        lda tile_n
        and #$0F
        beq L6D4F

L6D3E:
        jsr print_inline
        high_text "-Blocked!"
        .byte $87,$00
        jmp finish_turn

L6D4F:
        lda tile_n
        cmp #$80
        beq L6D3E
        clc
        lda world_x
        adc $02
        and #$3F
        sta world_x
        clc
        lda world_y
        adc $03
        and #$3F
        sta world_y
        jsr random_byte
        cmp $F6
        bcc L6D71
        jmp finish_turn

L6D71:
        jsr L58F7
        lda #$00
        sta $FB
        jsr print_inline
        .byte $8D
        high_text "ARGH! A TRAP!"
        .byte $8D,$00
        lda #$10
        sta $F0

L6D8F:
        ldy #$10

L6D91:
        bit speaker
        ldx $F0

L6D96:
        dex
        bne L6D96
        dey
        bne L6D91
        inc $F0
        bne L6D8F
        jsr sound_27
        jsr sound_27
        jsr sound_27
        jsr sound_27
        lda $4E30
        bne L6DB4
        jmp L5416

L6DB4:
        jsr print_inline
        high_text "Escaped! By use of Tools!"
        .byte $00
        sed
        sec
        lda $4E30
        sbc #$01
        sta $4E30
        cld
        jmp finish_turn

L6DDF:
        jsr print_inline
        high_text "Turn left"
        .byte $00
        lda $03
        beq L6DF9
        sta $02
        lda #$00
        sta $03
        jmp finish_turn

L6DF9:
        sec
        sbc $02
        sta $03
        lda #$00
        sta $02
        jmp finish_turn

L6E05:
        jsr print_inline
        high_text "Turn right"
        .byte $00
        lda $02
        beq L6E20
        sta $03
        lda #$00
        sta $02
        jmp finish_turn

L6E20:
        sec
        sbc $03
        sta $02
        lda #$00
        sta $03
        jmp finish_turn

L6E2C:
        jsr print_inline
        high_text "Retreat"
        .byte $00
        lda tile_s
        and #$8F
        beq L6E4E
        jsr print_inline
        high_text "-Blocked!"
        .byte $87,$00
        jmp finish_turn

L6E4E:
        lda world_x
        sec
        sbc $02
        and #$3F
        sta world_x
        lda world_y
        sec
        sbc $03
        and #$3F
        sta world_y
        jmp finish_turn

L6E63:
        jsr print_inline
        high_text "Pass"
        .byte $00
        jmp finish_turn

L6E6E:
        lda #$00
        sta $6F6C
        sta $6F6D
        sta $17
        sta $18
        jsr L58F7

L6E7D:
        lda $6F6C
        clc
        adc $17
        and #$3F
        sta $F4
        lda $6F6D
        clc
        adc $18
        and #$3F
        sta $F5
        jsr map_cell
        bne L6E99
        jmp L6F3F

L6E99:
        cmp #$10
        beq L6EB8
        cmp #$78
        bcc L6EA5
        cmp #$F0
        bcc L6EB8

L6EA5:
        cmp #$08
        beq L6EE2
        cmp #$0C
        beq L6ED4
        cmp #$04
        beq L6EF3
        cmp #$70
        beq L6F04
        jmp L6F23

L6EB8:
        ldx #$00
        ldy #$00
        jsr L6F55
        ldx #$00
        ldy #$01
        jsr L6F55
        ldx #$02
        ldy #$01
        jsr L6F55
        ldx #$02
        ldy #$00
        jsr L6F55

L6ED4:
        ldx #$01
        ldy #$01
        jsr L6F55
        ldx #$03
        ldy #$00
        jsr L6F55

L6EE2:
        ldx #$01
        ldy #$00
        jsr L6F55
        ldx #$03
        ldy #$01
        jsr L6F55
        jmp L6F3F

L6EF3:
        ldx #$01
        ldy #$00
        jsr L6F55
        ldx #$03
        ldy #$00
        jsr L6F55
        jmp L6F3F

L6F04:
        ldx #$00
        ldy #$00
        jsr L6F55
        ldx #$00
        ldy #$01
        jsr L6F55
        ldx #$02
        ldy #$00
        jsr L6F55
        ldx #$02
        ldy #$01
        jsr L6F55
        jmp L6F3F

L6F23:
        ldx #$01
        ldy #$00
        jsr L6F55
        ldx #$02
        ldy #$00
        jsr L6F55
        ldx #$02
        ldy #$01
        jsr L6F55
        ldx #$01
        ldy #$01
        jsr L6F55

L6F3F:
        inc $17
        lda $17
        and #$3F
        sta $17
        beq L6F4C

L6F49:
        jmp L6E7D

L6F4C:
        inc $18
        lda $18
        cmp #$40
        bcc L6F49
        rts

L6F55:
        stx $02
        sty $03
        lda $17
        asl a
        asl a
        adc $02
        sta $F0
        lda $18
        asl a
        adc $03
        sta $F1
        jsr draw_dot
        rts

; combat scratch
        .byte $00, $00  ;   ..

cmd_attack:
        jsr print_inline
        high_text "Attack--"
        .byte $00
        lda location
        cmp #$04
        bcc L6F84
        jmp L7185

L6F84:
        lda $DB
        beq L6F9A
        jsr print_inline
        high_text "PARALYZED!"
        .byte $87,$00
        jmp finish_turn

L6F9A:
        jsr read_direction
        jsr sound_33
        jsr find_object
        stx $F1
        cpx #$00
        bne L6FAC
        jmp L7178

L6FAC:
        jsr random_byte
        lsr a
        cmp agility
        bcc L6FB8
        jmp L7178

L6FB8:
        jsr flash_direction
        jsr L57D3
        jsr print_inline
        high_text "--HIT!!!"
        .byte $00
        jsr sound_24
        lda $4E2B
        asl a
        asl a
        asl a
        adc strength
        lsr a
        lsr a
        sta $F0
        ldx $F1

L6FDC:
        sec
        lda object_hp,x
        sbc $F0
        bcc L7044
        sta object_hp,x
        jsr flash_direction
        lda object_tile,x
        cmp #$40
        beq L6FF4
        jmp finish_turn

L6FF4:
        jsr invert_view
        jsr sound_2a
        jsr invert_view
        ldx $F1
        lda object_x,x
        sta $F4
        lda object_y,x
        sta $F5
        jsr map_cell
        lda under_tile,x
        sta ($06),y
        lda $F4
        sta object_y,x
        lda $F5
        sta object_x,x
        sta $F4
        lda object_y,x
        sta $F5
        jsr map_cell
        lda object_tile,x
        sta ($06),y
        lda #$84
        sta object_action,x
        jsr print_inline
        .byte $8D
        high_text "SHE'S GONE!!!"
        .byte $00
        jmp finish_turn

L7044:
        lda object_x,x
        sta $F4
        lda object_y,x
        sta $F5
        jsr map_cell
        ldy #$00
        lda under_tile,x
        sta ($06),y
        lda object_tile,x
        cmp #$40
        bne L7066

; Tile $40 defeated. END overlays the dungeon renderer and takes control.
chain_ending:
        jsr chain
        .byte "END",0

L7066:
        cmp #$60
        bne L707C
        sed
        clc
        lda $4E2F
        adc #$02
        bcc L7075
        lda #$99

L7075:
        sta $4E2F
        cld
        jmp L7100

L707C:
        cmp #$FC
        bne L70B4
        stx $F0
        jsr random_byte
        cmp #$40
        bcs L7098
        sed
        clc
        lda $4E30
        adc #$01
        bcc L7094
        lda #$99

L7094:
        sta $4E30
        cld

L7098:
        jsr random_byte
        and #$0F
        beq L70AF
        tax
        sed
        clc
        lda $4EA0,x
        adc #$01
        bcc L70AB
        lda #$99

L70AB:
        sta $4EA0,x
        cld

L70AF:
        ldx $F0
        jmp L7100

L70B4:
        cmp #$F0
        bne L70E3
        stx $F0
        jsr random_byte
        cmp #$40
        bcs L70CC
        sed
        clc
        lda $4EA5
        adc #$01
        sta $4EA5
        cld

L70CC:
        ldx $F0
        jsr random_byte
        and #$03
        adc #$01
        sed
        clc
        adc torches
        sta torches
        cld
        ldx $F0
        jmp L7100

L70E3:
        cmp #$F8
        bne L7100
        stx $F0
        jsr random_byte
        and #$01
        tax
        inx
        sed
        clc
        lda $4EA0,x
        adc #$01
        sta $4EA0,x
        cld
        ldx $F0
        jmp L7100

L7100:
        lda #$00
        sta under_tile,x
        sta object_hp,x
        sta object_x,x
        sta object_y,x
        sta object_tile,x
        jsr print_inline
        .byte $0D
        high_text "Killed--Gold+"
        .byte $00
        jsr random_byte
        and #$17
        ora #$01
        sta $F0
        jsr print_number
        sed
        clc
        lda gold_lo
        adc $F0
        tax
        lda gold_hi
        adc #$00
        bcc L7141
        ldx #$99
        txa

L7141:
        stx gold_lo
        sta gold_hi
        cld
        jsr print_inline
        high_text "--Exp.+"
        .byte $00
        jsr random_byte
        and #$03
        adc #$01
        sta $F0
        jsr print_number
        sed
        clc
        lda exp_lo
        adc $F0
        sta exp_lo
        lda exp_hi
        adc #$00
        sta exp_hi
        cld
        jsr flash_direction
        jmp finish_turn

L7178:
        jsr print_inline
        high_text "--Miss"
        .byte $00
        jmp finish_turn

L7185:
        jsr sound_33
        lda world_x
        clc
        adc $02
        sta $F4
        lda world_y
        clc
        adc $03
        sta $F5
        lda $F6
        jsr indexed_floor_cell
        and #$07
        bne L71A2
        jmp L7283

L71A2:
        ldx #$1F
        stx $F0

L71A6:
        lda object_x,x
        cmp $F4
        bne L71BE
        lda object_y,x
        cmp $F5
        bne L71BE
        lda under_tile,x
        cmp $F6
        bne L71BE
        jmp L71C7

L71BE:
        dec $F0
        ldx $F0
        bne L71A6
        jmp L7283

L71C7:
        jsr random_byte
        lsr a
        cmp agility
        bcc L71D3
        jmp L7283

L71D3:
        jsr print_inline
        high_text "HIT!"
        .byte $00
        jsr flash_direction
        jsr sound_24
        jsr flash_direction
        lda $4E2B
        asl a
        asl a
        asl a
        adc strength
        lsr a
        lsr a
        ldx $F0
        sta $F1
        lda object_hp,x
        sec
        sbc $F1
        bcc L7201
        sta object_hp,x
        jmp finish_turn

L7201:
        lda #$00
        sta object_hp,x
        sta object_tile,x
        sta under_tile,x
        lda object_x,x
        sta $F4
        lda object_y,x
        sta $F5
        lda $F6
        jsr indexed_floor_cell
        lda ($06),y
        and #$F0
        sta ($06),y
        jsr print_inline
        .byte $8D
        high_text "Killed--Gold+"
        .byte $00
        jsr random_byte
        and #$17
        ora #$01
        sta $F1
        jsr print_number
        sed
        clc
        lda gold_lo
        adc $F1
        tax
        lda gold_hi
        adc #$00
        bcc L7251
        lda #$99
        tax

L7251:
        stx gold_lo
        sta gold_hi
        cld
        jsr print_inline
        high_text "--Exp.+"
        .byte $00
        jsr random_byte
        and #$07
        sta $F1
        jsr print_number
        sed
        clc
        lda exp_lo
        adc $F1
        sta exp_lo
        lda exp_hi
        adc #$00
        sta exp_hi
        cld
        jmp finish_turn

L7283:
        jsr print_inline
        high_text "Miss"
        .byte $00
        jmp finish_turn

cmd_board:
        jsr print_inline
        high_text "Board"
        .byte $00
        lda location
        cmp #$04
        bcc L72B7

L729E:
        jsr print_inline
        .byte $8D,$87
        high_text "Think again, "
        .byte $00
        jsr print_name
        jmp finish_turn

L72B7:
        lda avatar_tile
        cmp #$78
        bcc L729E
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        jsr map_cell
        lda center_tile
        cmp #$22
        beq L72F1
        cmp #$24
        beq L72E8
        cmp #$26
        beq L72EB
        cmp #$28
        beq L72EE
        jsr print_inline
        high_text " what?"
        .byte $87,$00
        jmp finish_turn

L72E8:
        jmp L7308

L72EB:
        jmp L7360

L72EE:
        jmp L73A4

L72F1:
        jsr print_inline
        high_text " Horse"
        .byte $00
        lda #$08
        ldx #$00
        sta ($06,x)
        lda #$22
        sta avatar_tile
        jmp finish_turn

L7308:
        lda $4EAC
        bne L7348
        jsr print_inline
        high_text " Ship"
        .byte $8D
        high_text "THE CREW OF THIS SHIP"
        .byte $8D
        high_text "WILL NOT LET YOU BOARD!"
        .byte $87,$00
        jmp finish_turn

L7348:
        jsr print_inline
        high_text " Frigate"
        .byte $00
        lda #$00
        tay
        sta ($06),y
        lda #$24
        sta avatar_tile
        jmp finish_turn

L7360:
        lda $4EA9
        bne L738D
        jsr print_inline
        high_text " Plane"
        .byte $8D
        high_text "Strange you can't get in!"
        .byte $87,$00
        jmp finish_turn

L738D:
        jsr print_inline
        high_text " Plane"
        .byte $00
        lda #$08
        ldy #$00
        sta ($06),y
        lda #$26
        sta avatar_tile
        jmp finish_turn

L73A4:
        jsr print_inline
        high_text " Rocket"
        .byte $00
        lda $4EA7
        bne L73ED
        jsr print_inline
        high_text "A metallic voice commands:"
        .byte $8D
        high_text "YOU MUST HAVE AN ANKH!"
        .byte $87,$00
        jmp finish_turn

L73ED:
        lda #$08
        ldy #$00
        sta ($06),y
        lda #$28
        sta avatar_tile
        jmp finish_turn

cmd_cast:
        jsr print_inline
        high_text "Cast-"
        .byte $00
        lda $4E2D
        clc
        adc #$24
        jsr item_name
        lda $4EA1
        clc
        adc $4EA2
        bne L7433
        jsr print_inline
        .byte $8D
        high_text "Need wand or staff!"
        .byte $00
        jsr sound_chirp
        jmp finish_turn

L7433:
        lda $4E2D
        bne L743B
        jmp finish_turn

L743B:
        tax
        lda $4E80,x
        bne L7455
        jsr print_inline
        .byte $8D
        high_text "No spell!"
        .byte $00
        jsr sound_chirp
        jmp finish_turn

L7455:
        jsr sound_30
        ldx $4E2D
        sed
        sec
        lda $4E80,x
        sbc #$01
        sta $4E80,x
        cld
        lda location
        cmp #$04
        bcs L747F
        jsr print_inline
        high_text "-Failed!"
        .byte $00
        jsr sound_chirp
        jmp finish_turn

L747F:
        lda $4E2D
        bne L7487
        jmp finish_turn

L7487:
        cmp #$01
        beq L74B6
        cmp #$02
        beq L74BD
        cmp #$03
        beq L74E9
        cmp #$04
        beq L7501
        cmp #$05
        beq L74AA
        cmp #$06
        beq L74AD
        cmp #$07
        beq L74B0
        cmp #$08
        bne L74B3
        jmp L754C

L74AA:
        jmp L7524

L74AD:
        jmp L7527

L74B0:
        jmp L752F

L74B3:
        jmp L7573

L74B6:
        lda #$96
        sta $FB
        jmp finish_turn

L74BD:
        lda location
        cmp #$04
        beq L74F0

L74C4:
        lda $F6
        cmp #$0F
        bcc L74DC

L74CA:
        jsr print_inline
        high_text "-Failed!"
        .byte $00
        jsr sound_chirp
        jmp finish_turn

L74DC:
        clc
        adc #$01
        jsr indexed_floor_cell
        bne L74CA
        inc $F6
        jmp L7A31

L74E9:
        lda location
        cmp #$04
        beq L74C4

L74F0:
        lda $F6
        beq L7524
        sec
        sbc #$01
        jsr indexed_floor_cell
        bne L74CA
        dec $F6
        jmp L7A31

L7501:
        clc
        lda world_x
        adc $02
        and #$0F
        beq L74CA
        sta $F4
        lda world_y
        adc $03
        and #$0F
        beq L74CA
        sta $F5
        lda $F6
        jsr indexed_floor_cell
        bpl L74CA
        lda #$00
        sta ($06),y
        jmp finish_turn

L7524:
        jmp L7A47

L7527:
        jsr random_byte
        bmi L74CA
        jmp L7573

L752F:
        jsr L757E
        beq L74CA
        lda exp_hi
        asl a
        adc #$1E
        sta $F1
        lda object_hp,x
        sbc $F1
        sta object_hp,x
        bcs L7549
        jmp L7201

L7549:
        jmp finish_turn

L754C:
        jsr random_byte
        and #$0F
        ora #$01
        sta $F4
        jsr random_byte
        and #$0F
        ora #$01
        sta $F5
        lda $F6
        jsr indexed_floor_cell
        beq L7568
        jmp L74CA

L7568:
        lda $F4
        sta world_x
        lda $F5
        sta world_y
        jmp finish_turn

L7573:
        jsr L757E
        bne L757B
        jmp L74CA

L757B:
        jmp L7201

L757E:
        ldx #$1F

L7580:
        lda object_tile,x
        bne L758B

L7585:
        dex
        bne L7580
        lda #$00
        rts

L758B:
        lda under_tile,x
        cmp $F6
        bne L7585
        lda world_x
        clc
        adc $02
        cmp object_x,x
        bne L7585
        lda world_y
        clc
        adc $03
        cmp object_y,x
        bne L7585
        txa
        rts

cmd_descend:
        jsr print_inline
        high_text "Descend"
        .byte $00
        lda location
        cmp #$05
        beq L75CC
        cmp #$04
        beq L75CC

L75BE:
        jsr print_inline
        high_text " what?"
        .byte $87,$00
        jmp finish_turn

L75CC:
        lda center_tile
        and #$20
        beq L75BE
        lda location
        cmp #$04
        bne L75DC
        jmp L7A2D

L75DC:
        inc $F6
        jmp L7A31

; Require the world map and a walking avatar. Divide the cached cell by two to dispatch landmarks.
cmd_enter:
        jsr print_inline
        high_text "Enter"
        .byte $00
        lda location
        beq L75FC
        jsr print_inline
        high_text " what?"
        .byte $00
        jmp finish_turn

L75FC:
        lda avatar_tile
        cmp #$78
        bcs L7618
        jsr print_inline
        high_text "-Only on foot!"
        .byte $87,$00
        jmp finish_turn

L7618:
        lda center_tile
        lsr a
        sec
        sbc #$05
        bne L7623
        jmp enter_village

L7623:
        sbc #$01
        bne L762A
        jmp enter_town

L762A:
        sbc #$01
        bne L7631
        jmp enter_tower

L7631:
        sbc #$01
        bne L7638
        jmp enter_castle

L7638:
        sbc #$01
        bne L763F
        jmp enter_dungeon

L763F:
        sbc #$01
        bne L7646
        jmp L7766

L7646:
        jsr print_inline
        high_text " what?"
        .byte $00
        jmp finish_turn

enter_village:
        jsr print_inline
        high_text " village"
        .byte $00
        lda world_x
        sta saved_x
        lda world_y
        sta saved_y
        jsr save_area
        lda #$1F
        sta world_x
        lda #$3E
        sta world_y
        lda #$01
        sta location
        jsr load_area
        jsr load_dialogue
        lda #$04
        sta $10
        jmp finish_turn

enter_town:
        jsr print_inline
        high_text " town"
        .byte $00
        lda world_x
        sta saved_x
        lda world_y
        sta saved_y
        jsr save_area
        lda #$1F
        sta world_x
        lda #$3E
        sta world_y
        lda #$02
        sta location
        jsr load_area
        jsr load_dialogue
        lda #$04
        sta $10
        jmp finish_turn

enter_tower:
        jsr print_inline
        high_text " tower"
        .byte $00
        lda world_x
        sta saved_x
        lda world_y
        sta saved_y
        jsr save_area
        lda #$00
        sta $F6
        sta $03
        lda #$01
        sta $02
        lda #$05
        sta world_x
        sta world_y
        lda #$04
        sta location
        jsr load_area
        jsr load_file
        .byte "MONSTERS.",0
        jmp finish_turn

enter_castle:
        jsr print_inline
        high_text " castle"
        .byte $00
        lda world_x
        sta saved_x
        lda world_y
        sta saved_y
        jsr save_area
        lda #$1F
        sta world_x
        lda #$3E
        sta world_y
        lda #$03
        sta location
        jsr load_area
        jsr load_dialogue
        lda #$04
        sta $10
        jmp finish_turn

; Save the surface, initialize facing and (5,5), then replace SHAPES with MONSTERS.
enter_dungeon:
        jsr print_inline
        high_text " dungeon"
        .byte $00
        lda world_x
        sta saved_x
        lda world_y
        sta saved_y
        jsr save_area
        lda #$00
        sta $F6
        sta $03
        lda #$01
        sta $02
        lda #$05
        sta world_x
        sta world_y
        sta location
        jsr load_area
        jsr load_file
        .byte "MONSTERS.",0
        jmp finish_turn

L7766:
        jsr print_inline
        high_text "-The sign reads:"
        .byte $0D,$00
        ldx region
        beq L779F
        dex
        beq L77B4
        dex
        beq L77CF
        dex
        beq L77E5
        jsr print_inline
        high_text "ANOS: 2112 A.D."
        .byte $00
        jmp finish_turn

L779F:
        jsr print_inline
        high_text "ANOS: LEGENDS!"
        .byte $00
        jmp finish_turn

L77B4:
        jsr print_inline
        high_text "ANOS: 9,000,000 B.C."
        .byte $00
        jmp finish_turn

L77CF:
        jsr print_inline
        high_text "ANOS: 1423 B.C."
        .byte $00
        jmp finish_turn

L77E5:
        jsr print_inline
        high_text "ANOS: 1990 A.D."
        .byte $00
        jmp finish_turn

cmd_fire:
        jsr print_inline
        high_text "Fire"
        .byte $00
        lda avatar_tile
        cmp #$24
        beq L7817
        jsr print_inline
        high_text " what?"
        .byte $87,$00
        jmp finish_turn

L7817:
        jsr print_inline
        high_text " direct-"
        .byte $00
        jsr read_direction
        jsr L7847
        jsr find_object
        stx $F1
        cpx #$00
        bne L7835
        jmp L7178

L7835:
        jsr random_byte
        ora #$20
        sta $F0
        jsr flash_direction
        jsr sound_24
        ldx $F1
        jmp L6FDC

L7847:
        ldx #$01

L7849:
        txa
        tay

L784B:
        dey
        nop
        nop
        nop
        nop
        bne L784B
        bit speaker
        inx
        bne L7849
        rts

L7859:
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        jsr map_cell
        lda #$08
        sta ($06),y
        rts

cmd_get:
        jsr print_inline
        high_text "Get"
        .byte $00
        lda location
        cmp #$04
        bcc L787A
        jmp L78E9

L787A:
        lda center_tile
        cmp #$2A
        beq L78C5
        cmp #$2C
        beq L7891
        jsr print_inline
        high_text " what?"
        .byte $00
        jmp finish_turn

L7891:
        jsr print_inline
        high_text " weapon"
        .byte $00
        jsr L7859
        jsr random_byte
        and #$07
        beq L78B5
        tax
        sed
        clc
        lda $4E40,x
        adc #$01
        sta $4E40,x
        cld
        jmp finish_turn

L78B5:
        jsr print_inline
        high_text " - Empty!"
        .byte $00
        jmp finish_turn

L78C5:
        jsr print_inline
        high_text " armour"
        .byte $00
        jsr L7859
        jsr random_byte
        and #$03
        beq L78B5
        tax
        sed
        clc
        lda $4E60,x
        adc #$01
        sta $4E60,x
        cld
        jmp finish_turn

L78E9:
        lda center_tile
        cmp #$40
        beq L78FC
        jsr print_inline
        high_text " what?"
        .byte $00
        jmp finish_turn

L78FC:
        jsr print_inline
        high_text " chest!"
        .byte $8D
        high_text "It contains"
        .byte $00
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        lda $F6
        jsr indexed_floor_cell
        lda #$00
        sta ($06),y
        lda $F6
        cmp #$0F
        beq L7971
        jsr random_byte
        cmp #$40
        bcc L7960
        jsr print_inline
        high_text " gold!"
        .byte $00
        jsr random_byte
        and #$1F
        adc $F6
        adc $F6
        and #$77
        sed
        clc
        adc gold_lo
        tax
        lda gold_hi
        adc #$00
        bcc L7956
        lda #$99
        tax

L7956:
        stx gold_lo
        sta gold_hi
        cld
        jmp finish_turn

L7960:
        lda $F6
        lsr a
        bcc L7968
        jmp L78C5

L7968:
        jsr print_inline
        high_text " a"
        .byte $00
        jmp L7891

L7971:
        jsr print_inline
        high_text " tri-lithium!"
        .byte $00
        sed
        clc
        lda fuel
        adc #$01
        sta fuel
        cld
        jmp finish_turn

cmd_hyperspace:
        jsr print_inline
        high_text "Hyper WHAT?"
        .byte $00
        jmp finish_turn

cmd_ignite:
        jsr print_inline
        high_text "Ignite torch"
        .byte $00
        lda location
        cmp #$04
        bcs L79BC
        jmp finish_turn

L79BC:
        lda torches
        bne burn_torch
        jsr print_inline
        .byte $8D
        high_text "None owned!"
        .byte $87,$00
        jmp finish_turn

burn_torch:
        sed
        sec
        lda torches
        sbc #$01
        sta torches
        cld
        lda #$96
        sta $FB
        jmp finish_turn

cmd_jump:
        jsr print_inline
        high_text "Jump...WHEE..."
        .byte $00
        jmp finish_turn

cmd_klimb:
        jsr print_inline
        high_text "Klimb"
        .byte $00
        lda location
        cmp #$05
        beq L7A1D
        cmp #$04
        beq L7A1D

L7A10:
        jsr print_inline
        high_text " what?"
        .byte $00
        jmp finish_turn

L7A1D:
        lda center_tile
        and #$10
        beq L7A10
        lda location
        cmp #$04
        bne L7A2D
        jmp L75DC

L7A2D:
        dec $F6
        bmi L7A47

L7A31:
        jsr print_inline
        .byte $8D
        high_text "to Level "
        .byte $00
        lda $F6
        jsr print_number
        jmp finish_turn

L7A47:
        lda saved_x
        sta world_x
        lda saved_y
        sta world_y
        ldx #$00
        lda #$FF

L7A55:
        sta $4B00,x
        sta $4C00,x
        dex
        bne L7A55
        lda #$00
        sta location
        jsr load_area
        jsr load_file
        .byte "SHAPES",0
        lda saved_x
        sta world_x
        lda saved_y
        sta world_y
        lda planet
        beq L7A93
        lda $4E34
        sta $F4
        lda $4E35
        sta $F5
        jsr map_cell
        lda #$50
        sta ($06),y
        jmp finish_turn

L7A93:
        jsr write_file
        .word $4E00
        .word $0100
        .byte "PLAYER",0
        jmp finish_turn

; avatar_tile distinguishes plane ($26) and rocket ($28). Rocket requires fuel at fuel.
cmd_launch:
        lda avatar_tile
        cmp #$26
        bne L7AAD
        jmp L7BEB

L7AAD:
        cmp #$28
        beq launch_rocket
        jsr print_inline
        high_text "Launch what?"
        .byte $00
        jmp finish_turn

launch_rocket:
        jsr print_inline
        high_text "Launch rocket!"
        .byte $00
        lda fuel
        bne prepare_launch
        jsr print_inline
        .byte $8D
        high_text "A metallic voice says:"
        .byte $8D
        high_text "SHIP INCAPABLE OF LAUNCH!"
        .byte $00
        jmp finish_turn

prepare_launch:
        jsr print_inline
        .byte $8D
        high_text "PREPARE FOR LAUNCH!"
        .byte $8D,$00
        jsr load_file
        .byte "STARS.OBJ",0
        lda planet
        bne fly
        lda location
        bne fly
        lda world_x
        sta $4E34
        lda world_y
        sta $4E35
        lda #$01
        sta $4E33
        jsr save_area

; STARS occupies $8900 until RTS. Reload the destination and restore DNGDRAW before continuing.
fly:
        jsr $8900
        jsr load_area
        jsr load_file
        .byte "DNGDRAW.OBJ",0
        ldx #$00
        lda #$FF

reset_view_cache:
        sta $4B00,x
        sta $4C00,x
        dex
        bne reset_view_cache
        stx world_x
        stx world_y
        sta $10
        jsr print_inline
        high_text "(Press any key)"
        .byte $00
        lda strobe

L7B93:
        lda world_y
        clc
        adc #$02
        and #$3F
        sta world_y
        and #$07
        bne L7BA7
        lda world_x
        clc
        adc #$01
        sta world_x

L7BA7:
        jsr save_speed
        jsr update_view
        jsr restore_speed
        lda keyboard
        bpl L7B93
        bit strobe
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        jsr map_cell
        and #$7F
        cmp #$08
        beq L7BCC
        jmp L5416

L7BCC:
        lda planet
        bne L7BD9
        lda #$00
        sta $4E33
        jmp finish_turn

L7BD9:
        lda world_x
        sta $4E34
        lda world_y
        sta $4E35
        lda #$01
        sta $4E33
        jmp finish_turn

L7BEB:
        jsr print_inline
        high_text "Launch plane!"
        .byte $00
        lda $4EAB
        bne L7C36
        jsr print_inline
        .byte $8D
        high_text "Funny, this plane is"
        .byte $8D
        high_text "missing a brass button!"
        .byte $87,$00
        jmp finish_turn

L7C36:
        lda #$00
        sta $F2
        lda #$FF
        sta $F3
        jsr print_inline
        .byte $0D
        high_text "Cmd: "
        .byte $00

L7C48:
        jsr sound_21
        lda keyboard
        jsr normalize_key
        cmp #$8D
        bne L7C58
        jmp L7C9F

L7C58:
        cmp #$AF
        bne L7C5F
        jmp L7CB9

L7C5F:
        cmp #$95
        bne L7C66
        jmp L7CD3

L7C66:
        cmp #$88
        bne L7C6D
        jmp L7CEC

L7C6D:
        cmp #$CC
        bne L7C74
        jmp L7D05

L7C74:
        clc
        lda world_x
        adc $F2
        and #$3F
        sta world_x
        clc
        lda world_y
        adc $F3
        and #$3F
        sta world_y
        lda location
        beq L7C99
        lda world_x
        beq L7C96
        lda world_y
        beq L7C96
        jmp L7C99

L7C96:
        jmp leave_location

L7C99:
        jsr update_view
        jmp L7C48

L7C9F:
        lda #$00
        sta $F2
        lda #$FF
        sta $F3
        jsr print_inline
        high_text "North"
        .byte $0D
        high_text "Cmd: "
        .byte $00
        jmp L7C74

L7CB9:
        lda #$00
        sta $F2
        lda #$01
        sta $F3
        jsr print_inline
        high_text "South"
        .byte $0D
        high_text "Cmd: "
        .byte $00
        jmp L7C74

L7CD3:
        lda #$01
        sta $F2
        lda #$00
        sta $F3
        jsr print_inline
        high_text "East"
        .byte $0D
        high_text "Cmd: "
        .byte $00
        jmp L7C74

L7CEC:
        lda #$FF
        sta $F2
        lda #$00
        sta $F3
        jsr print_inline
        high_text "West"
        .byte $0D
        high_text "Cmd: "
        .byte $00
        jmp L7C74

L7D05:
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        jsr map_cell
        cmp #$08
        bne L7D26
        jsr print_inline
        high_text "Land plane."
        .byte $00
        jmp finish_turn

L7D26:
        jsr print_inline
        high_text "Land--NOT HERE!!!!!!"
        .byte $0D
        high_text "Cmd: "
        .byte $00
        jmp L7C74

cmd_magic:
        jsr print_inline
        high_text "Magic spell ready #"
        .byte $00
        jsr L6555
        sta $4E2D
        jsr print_inline
        high_text "Spell ready => "
        .byte $00
        lda $4E2D
        clc
        adc #$24
        jsr item_name
        jmp finish_turn

cmd_negate:
        jsr print_inline
        high_text "Negate time"
        .byte $00
        lda $4EAD
        bne L7DB7
        jsr print_inline
        high_text " How?"
        .byte $8D
        high_text "You're not Einstein"
        .byte $00
        jmp finish_turn

L7DB7:
        sed
        sec
        lda $4EAD
        sbc #$01
        sta $4EAD
        cld
        jsr print_inline
        .byte $8D
        high_text "You rub a coin...."
        .byte $00
        lda #$14
        sta $D9
        jmp finish_turn

cmd_offer:
        jsr print_inline
        high_text "Offer gold direct-"
        .byte $00
        jsr read_direction
        jsr find_object
        stx $F0
        lda #$8D
        jsr put_char
        cpx #$00
        bne L7E1C
        jsr print_inline
        high_text "Offer to whom?"
        .byte $00
        jmp finish_turn

L7E1C:
        jsr print_inline
        high_text "How much (*100) ? "
        .byte $00
        jsr L6555
        sta $FC
        lda #$00
        sta $FD
        jsr L6579
        ldx $F0
        lda object_action,x
        bpl L7E56
        lda location
        cmp #$02
        bne L7E56
        lda region
        cmp #$03
        bne L7E56
        jmp L7E71

L7E56:
        jsr print_inline
        high_text "Thank you very much!"
        .byte $00
        jmp finish_turn

L7E71:
        ldx $F0
        lda object_action,x
        cmp #$81
        beq L7E85
        cmp #$82
        beq L7EA7
        cmp #$83
        beq L7EE5
        jmp L7F0D

L7E85:
        lda $FC
        cmp #$05
        bcc L7E56
        jsr print_inline
        high_text "ENILNO IS YOURS!"
        .byte $00
        lda #$01
        sta $4E49
        jmp finish_turn

L7EA7:
        lda $FC
        cmp #$05
        bcc L7E56
        lda $4E36
        bne L7EC7
        jsr print_inline
        high_text "Earn the Ring!"
        .byte $00
        jmp finish_turn

L7EC7:
        jsr print_inline
        high_text "THE RING IS YOURS!"
        .byte $00
        lda #$01
        sta $4EA0
        jmp finish_turn

L7EE5:
        jsr random_byte
        and #$07
        sed
        clc
        tax
        inx
        lda $4E40,x
        adc #$01
        sta $4E40,x
        cld
        jsr print_inline
        high_text "HERE TAKE THIS!"
        .byte $00
        jmp finish_turn

L7F0D:
        jsr random_byte
        and #$07
        cmp #$06
        bcc L7F19
        jmp L7E56

L7F19:
        tax
        sed
        clc
        lda $FC
        adc $FC
        adc $FC
        adc $FC
        adc strength,x
        bcc L7F2B
        lda #$99

L7F2B:
        sta strength,x
        cld
        jsr print_inline
        high_text "ALAKAZAM!"
        .byte $00
        jmp finish_turn

cmd_pass:
        jsr print_inline
        high_text "Pass"
        .byte $00
        jmp finish_turn

cmd_quit:
        jsr print_inline
        high_text "Quit or save game."
        .byte $00
        lda location
        beq check_save_planet
        jsr print_inline
        .byte $8D
        high_text "Only outdoors!"
        .byte $87,$00
        jmp finish_turn

check_save_planet:
        lda planet
        beq check_save_transport
        jsr print_inline
        .byte $8D
        high_text "Only on Earth!"
        .byte $87,$00
        jmp finish_turn

check_save_transport:
        lda avatar_tile
        cmp #$78
        bcs save_on_foot
        jsr print_inline
        .byte $8D
        high_text "Only on foot!"
        .byte $87,$00
        jmp finish_turn

save_on_foot:
        jsr print_inline
        .byte $8D
        high_text "One moment please!"
        .byte $00
        jsr save_area
        jmp finish_turn

cmd_ready:
        jsr print_inline
        high_text "Ready weapon:"
        .byte $0D
        high_text "1-Da, 2-Ma, 3-Ax, 4-Bo,"
        .byte $0D
        high_text "5-Sw, 6-Gr, 7-Li, 8-Ph,"
        .byte $0D
        high_text "9-Qu. Which? "
        .byte $00
        jsr L6555
        sta $F0
        clc
        adc #$13
        jsr item_name
        ldx $F0
        lda $4E40,x
        bne L8049
        lda $F0
        beq L8049
        jsr print_inline
        high_text " not owned!"
        .byte $87
        .byte $00
        jmp finish_turn

L8049:
        lda $F0
        asl a
        asl a
        asl a
        cmp agility
        bcc L8081
        jsr print_inline
        high_text " <-Thou art not "
        .byte $8D
        high_text "agile enough to wield!"
        .byte $00
        jmp finish_turn

L8081:
        jsr print_inline
        high_text " ready."
        .byte $00
        lda $F0
        sta $4E2B
        jmp finish_turn

cmd_steal:
        jsr print_inline
        high_text "Steal direct-"
        .byte $00
        jsr read_direction
        clc
        lda world_x
        adc $17
        sta $F4
        clc
        lda world_y
        adc $18
        sta $F5
        lda #$8D
        jsr put_char
        jsr map_cell
        bmi L80C4
        cmp #$7C
        bne L80DC

L80C4:
        clc
        lda $F4
        adc $17
        sta $F4
        clc
        lda $F5
        adc $18
        sta $F5
        jsr map_cell
        cmp #$68
        bne L80DC
        jmp L80F5

L80DC:
        jsr print_inline
        high_text "No luck!"
        .byte $00
        jsr random_byte
        and #$07
        bne L80F2
        jsr L57D3

L80F2:
        jmp finish_turn

L80F5:
        lda class_index
        cmp #$03
        beq L8101
        jsr random_byte
        bmi L80DC

L8101:
        jsr random_byte
        bmi L80DC
        lda object_action
        cmp #$01
        beq L80DC
        lda location
        cmp #$01
        beq L8127
        cmp #$02
        bne L80DC
        lda world_y
        cmp #$20
        bcs L80DC
        lda world_x
        cmp #$20
        bcs L8150
        jmp L8176

L8127:
        lda world_y
        cmp #$20
        bcs L80DC
        lda world_x
        cmp #$20
        bcc L80DC
        jsr print_inline
        high_text "STEAL FOOD!"
        .byte $00
        sed
        clc
        lda food_hi
        adc #$01
        sta food_hi
        cld
        jmp finish_turn

L8150:
        jsr print_inline
        high_text "STEAL ARMOUR!"
        .byte $00
        jsr random_byte
        and #$03
        tax
        inx
        sed
        clc
        lda $4E60,x
        adc #$01
        sta $4E60,x
        cld
        jmp finish_turn

L8176:
        jsr print_inline
        high_text "STEAL WEAPONS!"
        .byte $00
        jsr random_byte
        and #$07
        tax
        inx
        sed
        clc
        lda $4E40,x
        adc #$01
        sta $4E40,x
        cld
        jmp finish_turn

cmd_transact:
        jsr print_inline
        high_text "Transact-"
        .byte $00
        jsr read_direction
        jsr find_object
        stx $F1
        lda #$8D
        jsr put_char
        lda location
        beq L81E1
        cpx #$00
        bne L81FB
        jsr map_cell
        bmi L81C9
        cmp #$7C
        bne L81E1

L81C9:
        clc
        lda $F4
        adc $17
        sta $F4
        clc
        lda $F5
        adc $18
        sta $F5
        jsr map_cell
        cmp #$68
        bne L81E1
        jmp L5B20

L81E1:
        jsr print_inline
        high_text "Funny, no response!"
        .byte $00
        jmp finish_turn

L81FB:
        lda object_action,x
        cmp #$80
        bcc L8205
        jmp npc_dialogue

L8205:
        lda object_tile,x
        cmp #$6C
        bne L820F
        jmp L83B6

L820F:
        lda object_tile,x
        cmp #$60
        bne L823C
        jsr print_inline
        high_text "A guard orders:"
        .byte $0D
        high_text "Pay your taxes!"
        .byte $00
        jmp finish_turn

L823C:
        cmp #$64
        bne L8260
        jsr print_inline
        high_text "A jester sings:"
        .byte $0D
        high_text "HO HO HO!"
        .byte $00
        jmp finish_turn

L8260:
        cmp #$68
        bne L82D6
        lda $DE
        cmp #$69
        bne L8270
        lda $DF
        and #$03
        beq L82A3

L8270:
        jsr print_inline
        high_text "A merchant inquires:"
        .byte $0D
        high_text "Will you buy my apples?"
        .byte $00
        jmp finish_turn

L82A3:
        jsr print_inline
        high_text "Richard Garriott moans:"
        .byte $0D
        high_text "John Miles is FIRED!"
        .byte $00
        jmp finish_turn

L82D6:
        cmp #$F0
        bne L82FF
        jsr print_inline
        high_text "A fighter says:"
        .byte $0D
        high_text "UGH! ME TOUGH!"
        .byte $00
        jmp finish_turn

L82FF:
        cmp #$F4
        bne L8321
        jsr print_inline
        high_text "A cleric says:"
        .byte $0D
        high_text "Believe!"
        .byte $00
        jmp finish_turn

L8321:
        cmp #$F8
        bne L8350
        jsr print_inline
        high_text "A wizard says:"
        .byte $0D
        high_text "Hex-e-poo-hex-on-you!"
        .byte $00
        jmp finish_turn

L8350:
        cmp #$FC
        bne L8381
        jsr print_inline
        high_text "A thief says:"
        .byte $0D
        high_text "Psst, wanna buy a watch?"
        .byte $00
        jmp finish_turn

L8381:
        jmp L81E1

; Subtract $80 from the action byte to get the speaker line number.
npc_dialogue:
        sec
        sbc #$80
        jsr say_line
        ldy #$07

pause_after_speech:
        inc $DE
        bne pause_after_speech
        inc $DF
        bne pause_after_speech
        dey
        bne pause_after_speech
        ldx $F1
        lda planet
        cmp #$09
        bne L83B3
        lda location
        cmp #$03
        bne L83B3
        lda object_action,x
        cmp #$81
        bne L83B3
        lda #$01
        sta $4E36

L83B3:
        jmp finish_turn

L83B6:
        jsr print_inline
        high_text "Welcome, my child "
        .byte $00
        jsr print_name
        jsr print_inline
        .byte $8D
        high_text "First my 50 GP tribute!"
        .byte $8D,$00
        lda #$50
        sta $FD
        lda #$00
        sta $FC
        jsr L6579
        jsr print_inline
        high_text "And for it I raise thee "
        .byte $00
        lda hp_hi
        ldx #$03
        cmp #$50
        bcc L842A
        ldx #$02
        cmp #$75
        bcc L842A
        ldx #$01
        cmp #$99
        bcc L842A
        ldx #$00

L842A:
        stx $F0
        txa
        ldx #$00
        jsr print_ax
        sed
        clc
        lda hp_hi
        adc $F0
        sta hp_hi
        cld
        jmp finish_turn

cmd_unlock:
        jsr print_inline
        high_text "Unlock direction-"
        .byte $00
        jsr read_direction
        lda $17
        bne L8473

L845C:
        jsr print_inline
        .byte $8D
        high_text "No door there!"
        .byte $87,$00
        jmp finish_turn

L8473:
        lda world_y
        sta $F5
        lda world_x
        clc
        adc $17
        sta $F4
        jsr map_cell
        cmp #$A0
        bne L845C
        lda $4E2F
        bne L84A4
        jsr print_inline
        .byte $8D
        high_text "No keys that fit!"
        .byte $87,$00
        jmp finish_turn

L84A4:
        sed
        sec
        lda $4E2F
        sbc #$01
        sta $4E2F
        cld
        lda center_tile
        asl a
        ldx #$00
        sta ($06,x)
        jmp finish_turn

L84B9:
        jsr show_floor_map

cmd_view:
        lda $4EA5
        bne L84D2
        jsr print_inline
        high_text "View what?"
        .byte $00
        jmp finish_turn

L84D2:
        jsr print_inline
        high_text "View"
        .byte $8D
        high_text "With magical helm!"
        .byte $00
        sed
        sec
        lda $4EA5
        sbc #$01
        sta $4EA5
        cld
        lda #$20
        sta $F4
        sta $F5
        lda location
        cmp #$04
        bcc L850E
        jsr L58F7
        jsr show_floor_map
        jmp L851C

L850E:
        jsr L6E6E
        bit strobe

L8514:
        lda keyboard
        bpl L8514
        bit strobe

L851C:
        ldx #$FF
        lda #$FF

L8520:
        sta $4B00,x
        sta $4C00,x
        dex
        bne L8520
        sta $4B00
        sta $4C00
        jmp finish_turn

cmd_wear:
        jsr print_inline
        high_text "Wear armour:"
        .byte $0D
        high_text "1-Cloth, 2-Leather, 3-Chain,"
        .byte $0D
        high_text "4-Plate, 5-Reflect, 6-Power,"
        .byte $0D
        high_text "Which? "
        .byte $00
        jsr L6555
        sta $F0
        cmp #$07
        bcc L8591
        lda #$00
        sta $F0

L8591:
        clc
        adc #$1D
        jsr item_name
        ldx $F0
        lda $4E60,x
        bne L85B4
        lda $F0
        beq L85B4
        jsr print_inline
        high_text " Not owned!"
        .byte $00
        jmp finish_turn

L85B4:
        lda $F0
        asl a
        asl a
        asl a
        cmp strength
        bcc L85EB
        jsr print_inline
        high_text " <-Thou art not"
        .byte $0D
        high_text "strong enough to wear!"
        .byte $00
        jmp finish_turn

L85EB:
        jsr print_inline
        high_text " worn."
        .byte $00
        lda $F0
        sta $4E2C
        jmp finish_turn

cmd_xit:
        jsr print_inline
        high_text "X-it"
        .byte $00
        lda avatar_tile
        cmp #$78
        bcc L8619
        jsr print_inline
        high_text " what?"
        .byte $87,$00
        jmp finish_turn

L8619:
        lda world_x
        sta $F4
        lda world_y
        sta $F5
        jsr map_cell
        lda center_tile
        cmp #$04
        beq L8646
        cmp #$00
        bne L8634
        lda avatar_tile
        cmp #$24
        beq L8646

L8634:
        jsr print_inline
        high_text "-Not here!"
        .byte $87,$00
        jmp finish_turn

L8646:
        lda avatar_tile
        asl a
        ldy #$00
        sta ($06),y
        lda class_index
        asl a
        clc
        adc #$78
        sta avatar_tile
        jmp finish_turn

cmd_yell:
        jsr print_inline
        high_text "Yell what?"
        .byte $8D,$00

L8668:
        lda keyboard
        bpl L8668
        cmp #$8D
        beq L867A
        jsr put_char
        bit strobe
        jmp L8668

L867A:
        jsr put_char
        bit strobe
        jmp finish_turn

cmd_ztats:
        jsr show_ztats
        jmp finish_turn
