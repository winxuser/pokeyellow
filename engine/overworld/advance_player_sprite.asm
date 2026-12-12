AdvancePlayerSpriteWithUpdate::
	ld a, [wOptions]
	bit BIT_SMOOTH_WALKING, a
	jr z, .legacy
	ld a, [wUpdateSpritesEnabled]
	dec a
	jr nz, .legacy
	ld a, [wWalkBikeSurfState]
	and a
	jr nz, .legacy
	ld a, [wStatusFlags5]
	bit BIT_SCRIPTED_MOVEMENT_STATE, a
	jr nz, .legacy
	ld hl, wMovementFlags
	ld a, [hl]
	and (1 << BIT_LEDGE_OR_FISHING) | (1 << BIT_SPINNING)
	jr nz, .legacy
	set BIT_WALK_FRAME_SHOWN, [hl]
	jr _AdvancePlayerSprite

.legacy
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	call _AdvancePlayerSprite
	pop af
	ld [wUpdateSpritesEnabled], a
	ret

WaitOverworldFrames::
	ld hl, wMovementFlags
	bit BIT_WALK_FRAME_SHOWN, [hl]
	jr nz, .smooth
	call DelayFrame
	jp DelayFrame
.smooth
	res BIT_WALK_FRAME_SHOWN, [hl]
	ld a, [wWalkCounter]
	and a
	jp nz, DelayFrame
	; Use the last pixel's display time to prepare the next tile when
	; the player is still holding the same direction.
	di
	call ReadJoypad
	ei
	ldh a, [hJoyHeld]
	and a
	jp z, DelayFrame
	ld b, a
	and PAD_BUTTONS
	jp nz, DelayFrame
	ld a, b
	dec a
	and b
	jp nz, DelayFrame
	ldh a, [hJoyInput]
	cp b
	jp nz, DelayFrame
	ret

_AdvancePlayerSprite::
	ld a, [wSpritePlayerStateData1YStepVector]
	ld b, a
	ld a, [wSpritePlayerStateData1XStepVector]
	ld c, a
	ld hl, wWalkCounter ; walking animation counter
	dec [hl]
	jr nz, .afterUpdateMapCoords
; if it's the end of the animation, update the player's map coordinates
	ld hl, wPikachuOverworldStateFlags
	res 5, [hl]
	ld a, [wYCoord]
	add b
	ld [wYCoord], a
	ld a, [wXCoord]
	add c
	ld [wXCoord], a
.afterUpdateMapCoords
	ld a, [wWalkCounter] ; walking animation counter
	cp $07
	jp nz, .scrollBackgroundAndSprites
; if this is the first iteration of the animation
	ld a, c
	cp $01
	jr nz, .checkIfMovingWest
; moving east
	ld a, [wMapViewVRAMPointer]
	ld e, a
	and $e0
	ld d, a
	ld a, e
	add $02
	and $1f
	or d
	ld [wMapViewVRAMPointer], a
	jr .adjustXCoordWithinBlock
.checkIfMovingWest
	cp $ff
	jr nz, .checkIfMovingSouth
; moving west
	ld a, [wMapViewVRAMPointer]
	ld e, a
	and $e0
	ld d, a
	ld a, e
	sub $02
	and $1f
	or d
	ld [wMapViewVRAMPointer], a
	jr .adjustXCoordWithinBlock
.checkIfMovingSouth
	ld a, b
	cp $01
	jr nz, .checkIfMovingNorth
; moving south
	ld a, [wMapViewVRAMPointer]
	add $40
	ld [wMapViewVRAMPointer], a
	jr nc, .adjustXCoordWithinBlock
	ld a, [wMapViewVRAMPointer + 1]
	inc a
	and $03
	or $98
	ld [wMapViewVRAMPointer + 1], a
	jr .adjustXCoordWithinBlock
.checkIfMovingNorth
	cp $ff
	jr nz, .adjustXCoordWithinBlock
; moving north
	ld a, [wMapViewVRAMPointer]
	sub $40
	ld [wMapViewVRAMPointer], a
	jr nc, .adjustXCoordWithinBlock
	ld a, [wMapViewVRAMPointer + 1]
	dec a
	and $03
	or $98
	ld [wMapViewVRAMPointer + 1], a
.adjustXCoordWithinBlock
	ld a, c
	and a
	jr z, .pointlessJump ; mistake?
.pointlessJump
	ld hl, wXBlockCoord
	ld a, [hl]
	add c
	ld [hl], a
	cp $02
	jr nz, .checkForMoveToWestBlock
; moved into the tile block to the east
	xor a
	ld [hl], a
	ld hl, wXOffsetSinceLastSpecialWarp
	inc [hl]
	ld de, wCurrentTileBlockMapViewPointer
	call MoveTileBlockMapPointerEast
	jr .updateMapView
.checkForMoveToWestBlock
	cp $ff
	jr nz, .adjustYCoordWithinBlock
; moved into the tile block to the west
	ld a, $01
	ld [hl], a
	ld hl, wXOffsetSinceLastSpecialWarp
	dec [hl]
	ld de, wCurrentTileBlockMapViewPointer
	call MoveTileBlockMapPointerWest
	jr .updateMapView
.adjustYCoordWithinBlock
	ld hl, wYBlockCoord
	ld a, [hl]
	add b
	ld [hl], a
	cp $02
	jr nz, .checkForMoveToNorthBlock
; moved into the tile block to the south
	xor a
	ld [hl], a
	ld hl, wYOffsetSinceLastSpecialWarp
	inc [hl]
	ld de, wCurrentTileBlockMapViewPointer
	ld a, [wCurMapWidth]
	call MoveTileBlockMapPointerSouth
	jr .updateMapView
.checkForMoveToNorthBlock
	cp $ff
	jr nz, .updateMapView
; moved into the tile block to the north
	ld a, $01
	ld [hl], a
	ld hl, wYOffsetSinceLastSpecialWarp
	dec [hl]
	ld de, wCurrentTileBlockMapViewPointer
	ld a, [wCurMapWidth]
	call MoveTileBlockMapPointerNorth
.updateMapView
	; Keep VBlank from rebuilding OAM while the tile view is being replaced.
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	callfar LoadMapViewForScroll
	ld a, [wSpritePlayerStateData1YStepVector]
	cp $01
	jr nz, .checkIfMovingNorth2
; if moving south
	callfar ScheduleSouthRowRedraw
	jr .mapViewReady
.checkIfMovingNorth2
	cp $ff
	jr nz, .checkIfMovingEast2
; if moving north
	callfar ScheduleNorthRowRedrawBanked
	jr .mapViewReady
.checkIfMovingEast2
	ld a, [wSpritePlayerStateData1XStepVector]
	cp $01
	jr nz, .checkIfMovingWest2
; if moving east
	callfar ScheduleEastColumnRedrawBanked
	jr .mapViewReady
.checkIfMovingWest2
	cp $ff
	jr nz, .mapViewReady
; if moving west
	callfar ScheduleWestColumnRedraw
.mapViewReady
	pop af
	ld [wUpdateSpritesEnabled], a
.scrollBackgroundAndSprites
	ld a, [wMovementFlags]
	bit BIT_WALK_FRAME_SHOWN, a
	jr z, .scrollTwoPixels

	; A continuous step can start preparing before the prior pixel is
	; displayed. Finish that pixel before publishing another.
	call .waitForScroll
	call .scrollOnePixel
	call .cacheTilesOnFirstTick
	call .waitForScroll
	jr .scrollOnePixel

.waitForScroll
	ldh a, [hSCX]
	ld b, a
	ldh a, [rSCX]
	cp b
	jr nz, .wait
	ldh a, [hSCY]
	ld b, a
	ldh a, [rSCY]
	cp b
	ret z
.wait
	jp DelayFrame

.scrollTwoPixels
	call .getStepVector
	sla b
	sla c
	xor a
	call .shiftSpritesAndBackground
.cacheTilesOnFirstTick
	ld a, [wWalkCounter]
	cp 7
	ret nz
	; Menus use cached tile IDs, but the new strip only needs attributes.
	jpfar CacheMapTileIDs

.scrollOnePixel
	call .getStepVector
	ld a, 1 << BIT_WALK_HALF_PIXEL
	jr .shiftSpritesAndBackground

.getStepVector
	ld a, [wSpritePlayerStateData1YStepVector]
	ld b, a
	ld a, [wSpritePlayerStateData1XStepVector]
	ld c, a
	ret

.shiftSpritesAndBackground
	ld d, a ; toggle the interpolation flag on each half of a smooth tick
; shift all the sprites in the direction opposite of the player's motion
; so that the player appears to move relative to them
	; VBlank builds OAM from a consistent set of sprite coordinates.
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	ld hl, wSprite01StateData1YPixels
	ld e, 15
.spriteShiftLoop
	ld a, [hl]
	sub b
	ld [hli], a
	inc l
	ld a, [hl]
	sub c
	ld [hl], a
	ld a, $0e
	add l
	ld l, a
	dec e
	jr nz, .spriteShiftLoop
.done
	ld hl, wMovementFlags
	ld a, [hl]
	xor d
	ld [hl], a
	ldh a, [hSCY]
	add b
	ldh [hSCY], a ; update background scroll Y
	ldh a, [hSCX]
	add c
	ldh [hSCX], a ; update background scroll X
	pop af
	ld [wUpdateSpritesEnabled], a
	ret

; the following four functions are used to move the pointer to the upper left
; corner of the tile block map in the direction of motion

MoveTileBlockMapPointerEast::
	ld a, [de]
	add $01
	ld [de], a
	ret nc
	inc de
	ld a, [de]
	inc a
	ld [de], a
	ret

MoveTileBlockMapPointerWest::
	ld a, [de]
	sub $01
	ld [de], a
	ret nc
	inc de
	ld a, [de]
	dec a
	ld [de], a
	ret

MoveTileBlockMapPointerSouth::
	add MAP_BORDER * 2
	ld b, a
	ld a, [de]
	add b
	ld [de], a
	ret nc
	inc de
	ld a, [de]
	inc a
	ld [de], a
	ret

MoveTileBlockMapPointerNorth::
	add MAP_BORDER * 2
	ld b, a
	ld a, [de]
	sub b
	ld [de], a
	ret nc
	inc de
	ld a, [de]
	dec a
	ld [de], a
	ret
