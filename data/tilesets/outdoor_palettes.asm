; One attribute per outdoor tile. Yellow’s outdoor graphics differ from Red’s.
	ALIGN 8
OutdoorTilePalettes:
	db MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_GREEN, 0 ; $00–$03
	db 0, MAP_BG_ROOF, MAP_BG_ROOF, MAP_BG_ROOF ; $04–$07
	db MAP_BG_ROOF, MAP_BG_ROOF, 0, 0 ; $08–$0b
	db 0, MAP_BG_GREEN, 0, 0 ; $0c–$0f
	db 0, 0, MAP_BG_ROOF, 0 ; $10–$13
	db MAP_BG_WATER, MAP_BG_ROOF, MAP_BG_ROOF, MAP_BG_ROOF ; $14–$17
	db MAP_BG_ROOF, MAP_BG_ROOF, 0, 0 ; $18–$1b
	db 0, 0, 0, 0 ; $1c–$1f
	db 0, 0, 0, 0 ; $20–$23
	db MAP_BG_WATER, MAP_BG_ROOF, MAP_BG_ROOF, MAP_BG_ROOF ; $24–$27
	db MAP_BG_ROOF, MAP_BG_ROOF, MAP_BG_GREEN, MAP_BG_GREEN ; $28–$2b
	db MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_GREEN, 0 ; $2c–$2f
	db 0, 0, MAP_BG_WATER, MAP_BG_WATER ; $30–$33
	db MAP_BG_WATER, MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_GREEN ; $34–$37
	db MAP_BG_ROOF, MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_GREEN ; $38–$3b
	db MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_GREEN, 0 ; $3c–$3f
	db MAP_BG_GREEN, MAP_BG_GREEN, 0, 0 ; $40–$43
	db 0, 0, MAP_BG_ROOF, MAP_BG_ROOF ; $44–$47
	db MAP_BG_WATER, MAP_BG_WATER, 0, 0 ; $48–$4b
	db 0, 0, 0, 0 ; $4c–$4f
	db MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_ROOF ; $50–$53
	db MAP_BG_WATER, MAP_BG_GREEN, MAP_BG_GREEN, MAP_BG_GREEN ; $54–$57
	db MAP_BG_GREEN, MAP_BG_GREEN, 0, 0 ; $58–$5b
	db 0, 0, 0, 0 ; $5c–$5f
	ds $100 - (@ - OutdoorTilePalettes), MAP_BG_TEXT
	assert LOW(OutdoorTilePalettes) == 0
