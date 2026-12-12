DEF MAP_ATTRIBUTE_WRAM_BANK EQU 2
DEF MAP_ATTRIBUTE_BUFFER_BIT EQU 1 ; $d000 tiles, $d200 attributes

DEF wCachedMapTiles EQU $d000
DEF wCachedMapAttributes EQU $d200
ASSERT SCREEN_AREA <= wCachedMapAttributes - wCachedMapTiles
; The rest of Yellow retains its original 8 KiB WRAM0 linker layout (-w).

EnableMapDisplay::
	ldh a, [hOnCGB]
	and a
	jr z, .legacy
	; Set the hardware scroll and hide the old window before the first frame.
	xor a
	ldh [rSCX], a
	ldh [rSCY], a
	ld a, SCREEN_HEIGHT_PX
	ldh [hWY], a
	ldh [rWY], a
	ld b, SET_PAL_OVERWORLD
	call RunPaletteCommand
	jp EnableLCD
.legacy
	call EnableLCD
	ld b, SET_PAL_OVERWORLD
	jp RunPaletteCommand

RefreshConnectedMapPalettes::
; c is the previous tileset. Shared tilesets keep their existing VRAM
; attribute map while the destination map's roof palette is loaded.
	ld a, [wCurMapTileset]
	cp c
	jr z, .keepAttributes
	; The Route 22/23 connection crosses two tilesets with the same
	; outdoor base palette.
	xor c
	cp OVERWORLD ^ PLATEAU
	jr nz, .reload
	ld a, c
	cp OVERWORLD
	jr z, .keepAttributes
	cp PLATEAU
	jr nz, .reload
.keepAttributes
	callfar HasNativeMapPalettes
	jr nz, .reload
	jpfar UpdateNativeMapBGPalettes
.reload
	ld b, SET_PAL_OVERWORLD
	jp RunPaletteCommand

LoadMapTilesetGraphics::
	ld hl, wTilesetGfxPtr
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, vTileset
	ld bc, $600
	ld a, [wTilesetBank]
	call FarCopyData
	ldh a, [hOnCGB]
	and a
	ret z

	call GetMapAttributeSources
	ret nc
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	push af
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, 1
	ldh [rVBK], a
	ld de, vTileset
	ld bc, $600
	pop af
	call FarCopyData
	xor a
	ldh [rVBK], a
	ret

LoadMapViewWithAttributes::
	call _LoadCurrentMapView
	ldh a, [hOnCGB]
	and a
	ret z

	call GetMapAttributeSources
	ret nc
	ldh a, [hAutoBGTransferEnabled]
	push af
	xor a
	ldh [hAutoBGTransferEnabled], a
	push hl
	call CacheMapTiles
	pop hl

	ld a, [wTilesetBank]
	push af
	ld a, [wTilesetBlocksPtr]
	ld e, a
	ld a, [wTilesetBlocksPtr + 1]
	ld d, a
	push de
	ld a, [hli]
	ld [wTilesetBank], a
	ld a, [hli]
	ld [wTilesetBlocksPtr], a
	ld a, [hl]
	ld [wTilesetBlocksPtr + 1], a
	; Attributes follow the same block layout and map-edge rules as tile IDs.
	call _LoadCurrentMapView
	pop de
	ld a, e
	ld [wTilesetBlocksPtr], a
	ld a, d
	ld [wTilesetBlocksPtr + 1], a
	pop af
	ld [wTilesetBank], a
	call CacheMapAttributesAndRestoreTiles
	pop af
	ldh [hAutoBGTransferEnabled], a
	ret

GetMapAttributeSources:
	ld a, [wCurMapTileset]
	cp NUM_TILESETS
	ret nc
	ld c, a
	ld b, 0
	ld hl, MapAttributeSources
	REPT 6
		add hl, bc
	ENDR
	scf
	ret

CacheMapTiles:
	ld hl, wTileMap
	ld de, wCachedMapTiles
	ld a, SCREEN_HEIGHT
.row
	push af
	ld b, SCREEN_WIDTH
	; The hardware stack is in WRAM bank 1. Avoid stack accesses while bank 2 is mapped.
	di
	ld a, MAP_ATTRIBUTE_WRAM_BANK
	ldh [rWBK], a
.column
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .column
	xor a
	ldh [rWBK], a
	ei
	pop af
	dec a
	jr nz, .row
	ret

CacheMapAttributesAndRestoreTiles:
	ld hl, wTileMap
	ld de, wCachedMapTiles
	ld a, SCREEN_HEIGHT
.row
	push af
	ld b, SCREEN_WIDTH
	di
	ld a, MAP_ATTRIBUTE_WRAM_BANK
	ldh [rWBK], a
.column
	ld a, [hl]
	res 4, a ; ignore the unused bit 4
	set MAP_ATTRIBUTE_BUFFER_BIT, d
	ld [de], a
	res MAP_ATTRIBUTE_BUFFER_BIT, d
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, .column
	xor a
	ldh [rWBK], a
	ei
	pop af
	dec a
	jr nz, .row
	ret

RefreshMapAttributes:
	ld hl, wMapViewVRAMPointer
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wCachedMapAttributes
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call DrawMapAttributeRect
	ldh a, [hWY]
	cp SCREEN_HEIGHT_PX
	ret nc
	jr RefreshMapWindowAttributes

RefreshMapWindowAttributes::
	ld a, [wIsInBattle]
	and a
	ret nz

RefreshMapWindowBackdrop::
	callfar HasNativeMapPalettes
	ret nz
	ld hl, wMapViewVRAMPointer
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wTileMap
	ld bc, vBGMap1
	ld a, 1
	ldh [rVBK], a

	ld a, SCREEN_HEIGHT
.row
	push af
	push de
	ld a, SCREEN_WIDTH
.column
	push af
	push hl
	ld a, [hl]
	ld h, a
	di
	cp $60 ; map tiles occupy $00–$5f
	jr nc, .text

; The menu covers BG map 0 with a copy in the window. Match the tile against
; the actual scrolled BG cell before copying its palette, bank and flags.
	xor a
	ldh [rVBK], a
	call WaitForMapVRAM
	ld a, [de]
	cp h
	ld a, 1
	ldh [rVBK], a
	jr nz, .replacement
	call WaitForMapVRAM
	ld a, [de]
	jr .write
.replacement
; Some submenus restore the map buffer before BG map 0 is redrawn.
	pop hl
	push hl
	push de
	push bc
	ld b, [hl]
	ld de, wCachedMapTiles - wTileMap
	add hl, de
	ld a, MAP_ATTRIBUTE_WRAM_BANK
	ldh [rWBK], a
	ld a, [hl]
	cp b
	jr nz, .tileDefault
	set MAP_ATTRIBUTE_BUFFER_BIT, h
	ld a, [hl]
	ld c, a
	xor a
	ldh [rWBK], a
	ld a, c
	jr .restorePointers
.tileDefault
	xor a
	ldh [rWBK], a
	ld c, b
	call GetMapTilePalettePage
	ld h, a
	ld l, c
	ld a, [hl]
.restorePointers
	pop bc
	pop de
	jr .write
.text
	ld a, MAP_BG_TEXT
.write
	ld h, a
	call WaitForMapVRAM
	ld a, h
	ld [bc], a
	ei
	pop hl
	inc hl
	inc bc
	inc e
	ld a, e
	and $1f
	jr nz, .nextColumn
	ld a, e
	sub TILEMAP_WIDTH
	ld e, a
.nextColumn
	pop af
	dec a
	jr nz, .column

	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add c
	ld c, a
	jr nc, .nextWindowRow
	inc b
.nextWindowRow
	pop de
	ld a, e
	add TILEMAP_WIDTH
	ld e, a
	jr nc, .nextMapRow
	inc d
.nextMapRow
	ld a, d
	and $03
	or HIGH(vBGMap0)
	ld d, a
	pop af
	dec a
	jr nz, .row
	xor a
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
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a
	push bc
	call MapAttributeSourceAtVRAMAddress
	pop bc
	jr nc, .publish
	ld a, c
	cp REDRAW_ROW
	lb bc, 2, SCREEN_WIDTH
	jr z, .draw
	lb bc, SCREEN_HEIGHT, 2
.draw
	call DrawMapAttributeRect
.publish
	pop bc
	ld a, c
	ldh [hRedrawRowOrColumnMode], a
	ret

MapAttributeSourceAtVRAMAddress:
; de = wrapped BG map address. Return the matching cached cell in hl and carry.
	ld h, d
	ld l, e
	call .row
	ld c, a
	ld hl, wMapViewVRAMPointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call .row
	ld b, a
	ld a, c
	sub b
	and $1f
	cp SCREEN_HEIGHT
	jr nc, .outside
	ld b, a
	ld a, e
	sub l
	and $1f
	cp SCREEN_WIDTH
	jr nc, .outside
	ld c, a
	push de
	ld hl, wCachedMapAttributes
	ld e, c
	ld d, 0
	add hl, de
	ld a, b
	ld bc, SCREEN_WIDTH
	call AddNTimes
	pop de
	scf
	ret
.outside
	and a
	ret
.row
	ld a, h
	and 3
	swap a
	rrca
	ld b, a
	ld a, l
	rlca
	rlca
	rlca
	and 7
	or b
	ret

DrawMapAttributeRect:
; hl = cached map source, de = BG map, b = height, c = width.
	ld a, 1
	ldh [rVBK], a
.row
	push bc
	push de
	push hl
.column
	di
	ld a, MAP_ATTRIBUTE_WRAM_BANK
	ldh [rWBK], a
	ld a, [hli]
	ld b, a
	xor a
	ldh [rWBK], a
	call WaitForMapVRAM
	ld a, b
	ld [de], a
	ei
	inc e
	ld a, e
	and $1f
	jr nz, .nextColumn
	ld a, e
	sub TILEMAP_WIDTH
	ld e, a
.nextColumn
	dec c
	jr nz, .column
	pop hl
	pop de
	ld bc, SCREEN_WIDTH
	add hl, bc
	ld a, e
	add TILEMAP_WIDTH
	ld e, a
	jr nc, .nextRow
	inc d
.nextRow
	ld a, d
	and $03
	or HIGH(vBGMap0)
	ld d, a
	pop bc
	dec b
	jr nz, .row
	xor a
	ldh [rVBK], a
	ret

WaitForMapVRAM:
	ldh a, [rSTAT]
	and %10
	jr nz, WaitForMapVRAM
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
