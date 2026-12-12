MACRO tilepal
	ASSERT \1 == 0
	SHIFT
	REPT _NARG
		db MAP_BG_\1
		SHIFT
	ENDR
ENDM

OutdoorTilePalettes:
INCLUDE "color/tilesets/overworld.asm"
	ds $100 - (@ - OutdoorTilePalettes), MAP_BG_TEXT

; Tile IDs index a page of palette attributes for the active tileset.
; Palette categories for matching tiles come from dannye/pokered-gbc.
; https://github.com/dannye/pokered-gbc/tree/master/color/tilesets
MapTilePalettePages:
	table_width 1
	db HIGH(OutdoorTilePalettes) ; OVERWORLD
	db HIGH(RedsHouseTilePalettes) ; REDS_HOUSE_1
	db HIGH(PokecenterTilePalettes) ; MART
	db HIGH(ForestTilePalettes) ; FOREST
	db HIGH(RedsHouseTilePalettes) ; REDS_HOUSE_2
	db HIGH(GymTilePalettes) ; DOJO
	db HIGH(PokecenterTilePalettes) ; POKECENTER
	db HIGH(GymTilePalettes) ; GYM
	db HIGH(HouseTilePalettes) ; HOUSE
	db HIGH(GateTilePalettes) ; FOREST_GATE
	db HIGH(GateTilePalettes) ; MUSEUM
	db HIGH(UndergroundTilePalettes) ; UNDERGROUND
	db HIGH(GateTilePalettes) ; GATE
	db HIGH(ShipTilePalettes) ; SHIP
	db HIGH(ShipPortTilePalettes) ; SHIP_PORT
	db HIGH(CemeteryTilePalettes) ; CEMETERY
	db HIGH(InteriorTilePalettes) ; INTERIOR
	db HIGH(CavernTilePalettes) ; CAVERN
	db HIGH(LobbyTilePalettes) ; LOBBY
	db HIGH(MansionTilePalettes) ; MANSION
	db HIGH(LabTilePalettes) ; LAB
	db HIGH(ClubTilePalettes) ; CLUB
	db HIGH(FacilityTilePalettes) ; FACILITY
	db HIGH(PlateauTilePalettes) ; PLATEAU
	db HIGH(BeachHouseTilePalettes) ; BEACH_HOUSE
	assert_table_length NUM_TILESETS

	ds ALIGN[8]
RedsHouseTilePalettes:
INCLUDE "color/tilesets/reds_house.asm"
	ds $100 - (@ - RedsHouseTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
PokecenterTilePalettes:
INCLUDE "color/tilesets/pokecenter.asm"
	ds $100 - (@ - PokecenterTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
ForestTilePalettes:
INCLUDE "color/tilesets/forest.asm"
	ds $100 - (@ - ForestTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
GymTilePalettes:
INCLUDE "color/tilesets/gym.asm"
	ds $100 - (@ - GymTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
HouseTilePalettes:
INCLUDE "color/tilesets/house.asm"
	ds $100 - (@ - HouseTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
GateTilePalettes:
INCLUDE "color/tilesets/gate.asm"
	ds $100 - (@ - GateTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
UndergroundTilePalettes:
INCLUDE "color/tilesets/underground.asm"
	ds $100 - (@ - UndergroundTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
ShipTilePalettes:
INCLUDE "color/tilesets/ship.asm"
	ds $100 - (@ - ShipTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
ShipPortTilePalettes:
INCLUDE "color/tilesets/ship_port.asm"
	ds $100 - (@ - ShipPortTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
CemeteryTilePalettes:
INCLUDE "color/tilesets/cemetery.asm"
	ds $100 - (@ - CemeteryTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
InteriorTilePalettes:
INCLUDE "color/tilesets/interior.asm"
	ds $100 - (@ - InteriorTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
CavernTilePalettes:
INCLUDE "color/tilesets/cavern.asm"
	ds $100 - (@ - CavernTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
LobbyTilePalettes:
INCLUDE "color/tilesets/lobby.asm"
	ds $100 - (@ - LobbyTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
MansionTilePalettes:
INCLUDE "color/tilesets/mansion.asm"
	ds $100 - (@ - MansionTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
LabTilePalettes:
INCLUDE "color/tilesets/lab.asm"
	ds $100 - (@ - LabTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
ClubTilePalettes:
INCLUDE "color/tilesets/club.asm"
	ds $100 - (@ - ClubTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
FacilityTilePalettes:
INCLUDE "color/tilesets/facility.asm"
	ds $100 - (@ - FacilityTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
PlateauTilePalettes:
INCLUDE "color/tilesets/plateau.asm"
	ds $100 - (@ - PlateauTilePalettes), MAP_BG_TEXT

	ds ALIGN[8]
BeachHouseTilePalettes:
INCLUDE "color/tilesets/beach_house.asm"
	ds $100 - (@ - BeachHouseTilePalettes), MAP_BG_TEXT

PURGE tilepal
