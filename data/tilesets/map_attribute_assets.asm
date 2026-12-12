SECTION "Map attributes beach_house", ROMX
MapAttributes_beach_house:
	INCBIN "gfx/blocksets/beach_house.attr"
	assert @ - MapAttributes_beach_house == MapBlocksetEnd_beach_house - MapBlockset_beach_house
	ds $1000 - (@ - MapAttributes_beach_house), 0
MapBank1_beach_house:
	INCBIN "gfx/tilesets/beach_house_bank1.2bpp"
	assert @ - MapBank1_beach_house == $600

SECTION "Map attributes cavern", ROMX
MapAttributes_cavern:
	INCBIN "gfx/blocksets/cavern.attr"
	assert @ - MapAttributes_cavern == MapBlocksetEnd_cavern - MapBlockset_cavern
	ds $1000 - (@ - MapAttributes_cavern), 0
MapBank1_cavern:
	INCBIN "gfx/tilesets/cavern_bank1.2bpp"
	assert @ - MapBank1_cavern == $600

SECTION "Map attributes cemetery", ROMX
MapAttributes_cemetery:
	INCBIN "gfx/blocksets/cemetery.attr"
	assert @ - MapAttributes_cemetery == MapBlocksetEnd_cemetery - MapBlockset_cemetery
	ds $1000 - (@ - MapAttributes_cemetery), 0
MapBank1_cemetery:
	INCBIN "gfx/tilesets/cemetery_bank1.2bpp"
	assert @ - MapBank1_cemetery == $600

SECTION "Map attributes club", ROMX
MapAttributes_club:
	INCBIN "gfx/blocksets/club.attr"
	assert @ - MapAttributes_club == MapBlocksetEnd_club - MapBlockset_club
	ds $1000 - (@ - MapAttributes_club), 0
MapBank1_club:
	INCBIN "gfx/tilesets/club_bank1.2bpp"
	assert @ - MapBank1_club == $600

SECTION "Map attributes facility", ROMX
MapAttributes_facility:
	INCBIN "gfx/blocksets/facility.attr"
	assert @ - MapAttributes_facility == MapBlocksetEnd_facility - MapBlockset_facility
	ds $1000 - (@ - MapAttributes_facility), 0
MapBank1_facility:
	INCBIN "gfx/tilesets/facility_bank1.2bpp"
	assert @ - MapBank1_facility == $600

SECTION "Map attributes forest", ROMX
MapAttributes_forest:
	INCBIN "gfx/blocksets/forest.attr"
	assert @ - MapAttributes_forest == MapBlocksetEnd_forest - MapBlockset_forest
	ds $1000 - (@ - MapAttributes_forest), 0
MapBank1_forest:
	INCBIN "gfx/tilesets/forest_bank1.2bpp"
	assert @ - MapBank1_forest == $600

SECTION "Map attributes gate", ROMX
MapAttributes_gate:
	INCBIN "gfx/blocksets/gate.attr"
	assert @ - MapAttributes_gate == MapBlocksetEnd_gate - MapBlockset_gate
	ds $1000 - (@ - MapAttributes_gate), 0
MapBank1_gate:
	INCBIN "gfx/tilesets/gate_bank1.2bpp"
	assert @ - MapBank1_gate == $600

SECTION "Map attributes gym", ROMX
MapAttributes_gym:
	INCBIN "gfx/blocksets/gym.attr"
	assert @ - MapAttributes_gym == MapBlocksetEnd_gym - MapBlockset_gym
	ds $1000 - (@ - MapAttributes_gym), 0
MapBank1_gym:
	INCBIN "gfx/tilesets/gym_bank1.2bpp"
	assert @ - MapBank1_gym == $600

SECTION "Map attributes house", ROMX
MapAttributes_house:
	INCBIN "gfx/blocksets/house.attr"
	assert @ - MapAttributes_house == MapBlocksetEnd_house - MapBlockset_house
	ds $1000 - (@ - MapAttributes_house), 0
MapBank1_house:
	INCBIN "gfx/tilesets/house_bank1.2bpp"
	assert @ - MapBank1_house == $600

SECTION "Map attributes interior", ROMX
MapAttributes_interior:
	INCBIN "gfx/blocksets/interior.attr"
	assert @ - MapAttributes_interior == MapBlocksetEnd_interior - MapBlockset_interior
	ds $1000 - (@ - MapAttributes_interior), 0
MapBank1_interior:
	INCBIN "gfx/tilesets/interior_bank1.2bpp"
	assert @ - MapBank1_interior == $600

SECTION "Map attributes lab", ROMX
MapAttributes_lab:
	INCBIN "gfx/blocksets/lab.attr"
	assert @ - MapAttributes_lab == MapBlocksetEnd_lab - MapBlockset_lab
	ds $1000 - (@ - MapAttributes_lab), 0
MapBank1_lab:
	INCBIN "gfx/tilesets/lab_bank1.2bpp"
	assert @ - MapBank1_lab == $600

SECTION "Map attributes lobby", ROMX
MapAttributes_lobby:
	INCBIN "gfx/blocksets/lobby.attr"
	assert @ - MapAttributes_lobby == MapBlocksetEnd_lobby - MapBlockset_lobby
	ds $1000 - (@ - MapAttributes_lobby), 0
MapBank1_lobby:
	INCBIN "gfx/tilesets/lobby_bank1.2bpp"
	assert @ - MapBank1_lobby == $600

SECTION "Map attributes mansion", ROMX
MapAttributes_mansion:
	INCBIN "gfx/blocksets/mansion.attr"
	assert @ - MapAttributes_mansion == MapBlocksetEnd_mansion - MapBlockset_mansion
	ds $1000 - (@ - MapAttributes_mansion), 0
MapBank1_mansion:
	INCBIN "gfx/tilesets/mansion_bank1.2bpp"
	assert @ - MapBank1_mansion == $600

SECTION "Map attributes overworld", ROMX
MapAttributes_overworld:
	INCBIN "gfx/blocksets/overworld.attr"
	assert @ - MapAttributes_overworld == MapBlocksetEnd_overworld - MapBlockset_overworld
	ds $1000 - (@ - MapAttributes_overworld), 0
MapBank1_overworld:
	INCBIN "gfx/tilesets/overworld_bank1.2bpp"
	assert @ - MapBank1_overworld == $600

SECTION "Map attributes plateau", ROMX
MapAttributes_plateau:
	INCBIN "gfx/blocksets/plateau.attr"
	assert @ - MapAttributes_plateau == MapBlocksetEnd_plateau - MapBlockset_plateau
	ds $1000 - (@ - MapAttributes_plateau), 0
MapBank1_plateau:
	INCBIN "gfx/tilesets/plateau_bank1.2bpp"
	assert @ - MapBank1_plateau == $600

SECTION "Map attributes pokecenter", ROMX
MapAttributes_pokecenter:
	INCBIN "gfx/blocksets/pokecenter.attr"
	assert @ - MapAttributes_pokecenter == MapBlocksetEnd_pokecenter - MapBlockset_pokecenter
	ds $1000 - (@ - MapAttributes_pokecenter), 0
MapBank1_pokecenter:
	INCBIN "gfx/tilesets/pokecenter_bank1.2bpp"
	assert @ - MapBank1_pokecenter == $600

SECTION "Map attributes reds_house", ROMX
MapAttributes_reds_house:
	INCBIN "gfx/blocksets/reds_house.attr"
	assert @ - MapAttributes_reds_house == MapBlocksetEnd_reds_house - MapBlockset_reds_house
	ds $1000 - (@ - MapAttributes_reds_house), 0
MapBank1_reds_house:
	INCBIN "gfx/tilesets/reds_house_bank1.2bpp"
	assert @ - MapBank1_reds_house == $600

SECTION "Map attributes ship", ROMX
MapAttributes_ship:
	INCBIN "gfx/blocksets/ship.attr"
	assert @ - MapAttributes_ship == MapBlocksetEnd_ship - MapBlockset_ship
	ds $1000 - (@ - MapAttributes_ship), 0
MapBank1_ship:
	INCBIN "gfx/tilesets/ship_bank1.2bpp"
	assert @ - MapBank1_ship == $600

SECTION "Map attributes ship_port", ROMX
MapAttributes_ship_port:
	INCBIN "gfx/blocksets/ship_port.attr"
	assert @ - MapAttributes_ship_port == MapBlocksetEnd_ship_port - MapBlockset_ship_port
	ds $1000 - (@ - MapAttributes_ship_port), 0
MapBank1_ship_port:
	INCBIN "gfx/tilesets/ship_port_bank1.2bpp"
	assert @ - MapBank1_ship_port == $600

SECTION "Map attributes underground", ROMX
MapAttributes_underground:
	INCBIN "gfx/blocksets/underground.attr"
	assert @ - MapAttributes_underground == MapBlocksetEnd_underground - MapBlockset_underground
	ds $1000 - (@ - MapAttributes_underground), 0
MapBank1_underground:
	INCBIN "gfx/tilesets/underground_bank1.2bpp"
	assert @ - MapBank1_underground == $600
