; Init leaves the MBC5 high latch clear. Far pointers and hLoadedROMBank
; track the low byte, so the build is limited to ROM banks $00–$ff.
BankswitchCommon::
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	ret

Bankswitch::
; self-contained bankswitch, use this when not in the home bank
; switches to the bank in b
	ldh a, [hLoadedROMBank]
	push af
	ld a, b
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	call JumpToAddress
	pop bc
	ld a, b
	ldh [hLoadedROMBank], a
	ld [rROMB0], a
	ret
JumpToAddress::
	jp hl

OpenSRAM::
	push af
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	pop af
	ld [rRAMB], a
	ret

CloseSRAM::
	push af
	ld a, 0
	ld [rRAMG], a
	pop af
	ret
