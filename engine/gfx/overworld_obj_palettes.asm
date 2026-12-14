RebuildNativeMapOBPalettes::
; Allocate by palette contents rather than by graphic. This shares a hardware
; slot between sprites using the same palette and keeps OAM updates O(1).
	ld hl, wOverworldObjPointers
	ld bc, 8 * 2
	xor a
	call FillMemory
	ld hl, wOverworldObjSlots
	ld bc, NUM_SPRITESTATEDATA_STRUCTS
	xor a
	call FillMemory
; Reserve the player's and follower's colours before map NPCs.
	xor a
	ld e, SPRITE_RED
	call AssignMapSpritePalette
	ld a, NUM_SPRITESTATEDATA_STRUCTS - 1
	ld e, SPRITE_PIKACHU
	call AssignMapSpritePalette
	ld a, 1
.npcLoop
	push af
	swap a
	ld l, a
	ld h, HIGH(wSpriteStateData1)
	ld e, [hl]
	pop af
	push af
	ld d, a
	ld a, e
	and a
	ld a, d
	call nz, AssignMapSpritePalette
	pop af
	inc a
	cp NUM_SPRITESTATEDATA_STRUCTS - 1
	jr nz, .npcLoop
	jp UpdateNativeMapOBPalettes

AssignMapSpritePalette:
; a = sprite state index, e = sprite picture ID.
	push af
	ld a, e
	cp NUM_SPRITES + 1
	jr nc, .mapDefault
	ld d, 0
	ld hl, OverworldSpritePalettes
	add hl, de
	add hl, de
	ld a, [hli]
	bit 1, [hl]
	jr nz, .individual
	bit 0, [hl]
	jr z, .base
	cp LOW(OVERWORLD_PAL_MAP_DEFAULT)
	jr nc, .mapDefault
	ld de, CGBExtraOverworldOBPalettes
	call GetOverworldPaletteAddress
	jr .allocate
.individual
	cp NUM_SPRITES + 1
	jr nc, .mapDefault
	ld de, CGBIndividualOverworldPalettes
	call GetOverworldPaletteAddress
	jr .allocate
.base
	ld de, CGBBasePalettes
	call GetOverworldPaletteAddress
	jr .allocate
.mapDefault
	ld hl, wCGBBasePalPointers
	ld a, [hli]
	ld e, a
	ld d, [hl]
.allocate
	ld hl, wOverworldObjPointers
	ld c, 0
.find
	ld a, c
	cp OVERWORLD_OBJ_EFFECT
	jr z, .next
	ld a, [hli]
	ld b, a
	ld a, [hld]
	or b
	jr z, .store
; Multiple independently editable palettes may have identical RGB values.
; This routine and all colour tables live in the same ROM bank.
	ld a, [hli]
	ld b, a
	ld a, [hld]
	push hl
	push de
	push bc
	ld h, a
	ld l, b
	ld b, PAL_SIZE
.compare
	ld a, [de]
	cp [hl]
	jr nz, .compared
	inc de
	inc hl
	dec b
	jr nz, .compare
.compared
	pop bc
	pop de
	pop hl
	jr z, .assigned
.next
	inc hl
	inc hl
	inc c
	ld a, c
	cp 8
	jr nz, .find
; Too many distinct palettes: use the player's slot rather than corrupting
; the reserved effect palette or an already allocated NPC palette.
	ld c, 0
	jr .assigned
.store
	ld [hl], e
	inc hl
	ld [hl], d
.assigned
	pop af
	ld e, a
	ld d, 0
	ld hl, wOverworldObjSlots
	add hl, de
	ld [hl], c
	ret

GetOverworldPaletteAddress:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, de
	ld d, h
	ld e, l
	ret

UpdateNativeMapOBPalettes::
	ld hl, wOverworldObjPointers
	ld c, 0
.loop
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	or e
	jr z, .next
	push hl
	push bc
	callfar TransferNativeMapOBP0
	pop bc
	pop hl
.next
	inc c
	ld a, c
	cp 8
	jr nz, .loop
	ret

INCLUDE "data/sprites/overworld_palettes.asm"

