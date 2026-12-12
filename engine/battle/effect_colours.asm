LoadMoveEffectColors:
; Frame blocks use OBJ slots 2 and 3. The subanimation caller restores them
; from the regular battle palettes before continuing to special effects.
	ldh a, [hOnCGB]
	and a
	ret z
	ld a, [wIsInBattle]
	and a
	ret z
	ld a, [wAnimationID]
	dec a
	cp NUM_ATTACKS
	ret nc
	ld hl, Moves + MOVE_TYPE
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld a, BANK(Moves)
	call GetFarByte
	cp NUM_TYPES
	ret nc
	add a
	ld e, a
	ld d, 0
	ld hl, MoveEffectColorPointers
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld a, $80 | (2 * PAL_SIZE)
	ldh [rOBPI], a
	push hl
	call .writePalette
	pop hl
.writePalette
	ld b, PAL_SIZE / 2
.color
	di
.wait
	ldh a, [rSTAT]
	and %10
	jr nz, .wait
	ld a, [hli]
	ldh [rOBPD], a
	ld a, [hli]
	ldh [rOBPD], a
	ei
	dec b
	jr nz, .color
	ret

MoveEffectColorPointers:
	table_width 2
	dw MoveEffectNormal    ; NORMAL
	dw MoveEffectFighting  ; FIGHTING
	dw MoveEffectFlying    ; FLYING
	dw MoveEffectPoison    ; POISON
	dw MoveEffectGround    ; GROUND
	dw MoveEffectRock      ; ROCK
	dw MoveEffectFlying    ; BIRD
	dw MoveEffectBug       ; BUG
	dw MoveEffectGhost     ; GHOST
	REPT UNUSED_TYPES_END - UNUSED_TYPES
		dw MoveEffectNormal
	ENDR
	dw MoveEffectFire      ; FIRE
	dw MoveEffectWater     ; WATER
	dw MoveEffectGrass     ; GRASS
	dw MoveEffectElectric  ; ELECTRIC
	dw MoveEffectPsychic   ; PSYCHIC_TYPE
	dw MoveEffectIce       ; ICE
	dw MoveEffectDragon    ; DRAGON
	assert_table_length NUM_TYPES

MoveEffectNormal:   RGB 31,31,31, 31,30,23, 20,18,14, 06,05,05
MoveEffectFighting: RGB 31,31,31, 31,27,15, 30,13,06, 13,04,03
MoveEffectFlying:   RGB 31,31,31, 26,30,31, 15,22,29, 06,09,17
MoveEffectPoison:   RGB 31,31,31, 29,22,31, 22,10,26, 09,03,12
MoveEffectGround:   RGB 31,31,31, 30,24,15, 22,14,07, 10,06,02
MoveEffectRock:     RGB 31,31,31, 25,23,20, 16,14,12, 07,05,05
MoveEffectBug:      RGB 31,31,31, 27,30,14, 15,23,07, 06,11,04
MoveEffectGhost:    RGB 31,31,31, 24,19,31, 15,08,24, 06,03,11
MoveEffectFire:     RGB 31,31,31, 31,28,11, 31,12,03, 17,02,02
MoveEffectWater:    RGB 31,31,31, 19,30,31, 06,19,31, 02,07,17
MoveEffectGrass:    RGB 31,31,31, 25,31,15, 10,23,07, 03,11,05
MoveEffectElectric: RGB 31,31,31, 31,31,16, 31,22,03, 17,09,01
MoveEffectPsychic:  RGB 31,31,31, 31,23,31, 29,10,22, 13,03,10
MoveEffectIce:      RGB 31,31,31, 25,31,31, 10,25,29, 04,11,16
MoveEffectDragon:   RGB 31,31,31, 24,24,31, 16,14,30, 07,05,16
