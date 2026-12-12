RefreshMapAttributes:
; The whole-screen packet has cleared both attribute maps. Colour the map
; tiles already in BG map 0, including the edges of its scrolling buffer.
	ld de, vBGMap0
	call GetMapTilePalettePage
	ld h, a
.loop
	di
	call .waitVRAM
	ld a, [de]
	ld l, a
	ld a, [hl]
	and a
	jr z, .next
	ld b, a
	ld a, 1
	ldh [rVBK], a
	call .waitVRAM
	ld a, b
	ld [de], a
	xor a
	ldh [rVBK], a
.next
	ei
	inc de
	ld a, d
	cp HIGH(vBGMap1)
	jr nz, .loop
	ldh a, [hWY]
	cp SCREEN_HEIGHT_PX
	ret nc
	jr RefreshMapWindowAttributes

.waitVRAM
	ldh a, [rSTAT]
	and %10
	jr nz, .waitVRAM
	ret

RefreshMapWindowAttributes::
; The dialogue window contains a copy of the map with text drawn over it.
; Paint both parts by tile ID so they keep their separate palettes.
	callfar HasNativeMapPalettes
	ret nz
	ld a, [wIsInBattle]
	and a
	ret nz
	call GetMapTilePalettePage
	ld b, a
	ld hl, wTileMap
	ld de, vBGMap1
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a

	ld a, SCREEN_HEIGHT
.row
	push af
	ld a, SCREEN_WIDTH
.column
	push af
	ld a, [hli]
	ld c, a
	ld a, [bc]
	push af
	di
	call RefreshMapAttributes.waitVRAM
	pop af
	ld [de], a
	ei
	inc de
	pop af
	dec a
	jr nz, .column

	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add e
	ld e, a
	jr nc, .nextRow
	inc d
.nextRow
	pop af
	dec a
	jr nz, .row
	pop af
	ldh [rVBK], a
	ret

DrawMapScrollAttributes::
; c = redraw mode. Update the new strip before VBlank copies its tile IDs.
	push bc
	ldh a, [hOnCGB]
	and a
	jr z, .publish
	ld a, [wDefaultPaletteCommand]
	cp SET_PAL_OVERWORLD
	jr nz, .publish
	ld a, [wIsInBattle]
	and a
	jr nz, .publish

	call GetMapTilePalettePage
	ld b, a
	ld a, 1
	ldh [rVBK], a
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a
	ld hl, wRedrawRowOrColumnSrcTiles
	ld a, c
	cp REDRAW_ROW
	jr z, .row
.columnLoop
	call .writeAttribute
	inc de
	call .writeAttribute
	ld a, TILEMAP_WIDTH - 1
	add e
	ld e, a
	jr nc, .columnNoCarry
	inc d
.columnNoCarry
	ld a, d
	and $03
	or HIGH(vBGMap0)
	ld d, a
	ld a, l
	cp LOW(wRedrawRowOrColumnSrcTiles + 2 * SCREEN_HEIGHT)
	jr nz, .columnLoop
	jr .done
.row
	push de
	call .rowLoop
	pop de
	ld a, TILEMAP_WIDTH
	add e
	ld e, a
	call .rowLoop
.done
	xor a
	ldh [rVBK], a
.publish
	pop bc
	ld a, c
	ldh [hRedrawRowOrColumnMode], a
	ret
.rowLoop
	call .writeAttribute
	inc e
	call .writeAttribute
	inc e
	ld a, e
	and $1f
	jr nz, .rowNoWrap
	ld a, e
	sub TILEMAP_WIDTH
	ld e, a
.rowNoWrap
	ld a, l
	cp LOW(wRedrawRowOrColumnSrcTiles + SCREEN_WIDTH)
	ret z
	cp LOW(wRedrawRowOrColumnSrcTiles + 2 * SCREEN_WIDTH)
	jr nz, .rowLoop
	ret

.writeAttribute
	ld a, [hli]
	ld c, a
	ld a, [bc]
	push af
	di
	call RefreshMapAttributes.waitVRAM
	pop af
	ld [de], a
	ei
	ret

GetMapTilePalettePage:
	ld a, [wCurMapTileset]
	cp NUM_TILESETS
	jr nc, .fallback
	ld hl, MapTilePalettePages
	add l
	ld l, a
	jr nc, .read
	inc h
.read
	ld a, [hl]
	ret
.fallback
	ld a, HIGH(OutdoorTilePalettes)
	ret
