; Screen-space centres of the two portraits, including OAM offsets.
DEF SHINY_ENEMY_Y EQU 44
DEF SHINY_ENEMY_X EQU 132
DEF SHINY_PLAYER_Y EQU 84
DEF SHINY_PLAYER_X EQU 44
DEF SHINY_STAR_TILE EQU $31 ; battle animation tile area
DEF SHINY_STAR_COUNT EQU 4
DEF SHINY_ORBIT_PHASES EQU 5
DEF SHINY_ORBIT_FRAME_DELAY EQU 3
DEF SHINY_PLAYER_OBJ_PALETTE EQU 2
DEF SHINY_ENEMY_OBJ_PALETTE EQU 3

PlayEnemyShinySparkle:
	ld hl, wEnemyMonDVs
	lb bc, SHINY_ENEMY_Y, SHINY_ENEMY_X
	jr PlayShinySparkle

PlayPlayerShinySparkle:
	ld hl, wBattleMonDVs
	lb bc, SHINY_PLAYER_Y, SHINY_PLAYER_X

PlayShinySparkle:
	ldh a, [hOnCGB]
	and a
	ret z
	ld a, [wOptions]
	bit BIT_BATTLE_ANIMATION, a
	ret nz
	call CheckShinyDVs
	ret nz

	push bc
	ld de, ShinyStarTile
	ld hl, vSprites tile SHINY_STAR_TILE
	lb bc, BANK(ShinyStarTile), 1
	call CopyVideoData
	call WaitForSoundToFinish
	ld a, $1f ; Swift's battle sound settings
	ld [wFrequencyModifier], a
	ld a, $60
	ld [wTempoModifier], a
	ld a, SFX_BATTLE_2B
	call PlaySound
	pop bc

	ld a, SHINY_STAR_COUNT ; a quarter turn per pass
.orbit
	push af
	ld hl, ShinyOrbitOffsets
	ld a, SHINY_ORBIT_PHASES
.phase
	push af
	ld de, wShadowOAM
	ld a, SHINY_STAR_COUNT
.star
	push af
	ld a, [hli]
	add b
	ld [de], a
	inc de
	ld a, [hli]
	add c
	ld [de], a
	inc de
	ld a, SHINY_STAR_TILE
	ld [de], a
	inc de
	ld a, c
	cp SHINY_ENEMY_X
	ld a, SHINY_PLAYER_OBJ_PALETTE
	jr nz, .palette
	ld a, SHINY_ENEMY_OBJ_PALETTE
.palette
	ld [de], a
	inc de
	pop af
	dec a
	jr nz, .star

	push hl
	push bc
	ld c, SHINY_ORBIT_FRAME_DELAY
	call DelayFrames
	pop bc
	pop hl
	pop af
	dec a
	jr nz, .phase
	pop af
	dec a
	jr nz, .orbit

	ld hl, wShadowOAM
	ld de, OBJ_SIZE
	REPT SHINY_STAR_COUNT
		ld [hl], 0
		add hl, de
	ENDR
	call DelayFrame
	jp WaitForSoundToFinish

; Y, X offsets for each star, accounting for the tile's four-pixel centre.
ShinyOrbitOffsets:
	db  -4,  21,  15,  -4,  -4, -29, -23,  -4
	db   2,  20,  14, -12, -10, -28, -22,   4
	db   7,  16,  11, -19, -15, -24, -19,  11
	db  11,  11,   7, -24, -19, -19, -15,  16
	db  14,   4,   2, -28, -22, -12, -10,  20
	assert @ - ShinyOrbitOffsets == SHINY_ORBIT_PHASES * SHINY_STAR_COUNT * 2

ShinyStarTile:
	dw `00011000
	dw `00033000
	dw `00133100
	dw `13333331
	dw `13333331
	dw `00133100
	dw `00033000
	dw `00011000
