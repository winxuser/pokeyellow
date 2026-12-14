# pokeyellow-gen-2-gfx

Pokémon Yellow with 2nd Gen. Graphical Enhancements.

**Note:** This repository used to be called **pokeyellow-gen-II**.

Original README follows...

# Pokémon Yellow [![Build Status][ci-badge]][ci]

This is a disassembly of Pokémon Yellow.

It builds the following ROMs:

- Pokemon Yellow (UE) [C][!].gbc  `sha1: cc7d03262ebfaf2f06772c1a480c7d9d5f4a38e1`
- YELLMONS.GB (debug build) `sha1: d44e96eddfbdad633cbe4e6e64915e9e198974b0`
- Dmgapse0.h08.patch `sha1: f3346a5559d52c296b8feab0cdbbfb0e250ac161`

To set up the repository, see [**INSTALL.md**](INSTALL.md).


## See also

- [**Wiki**][wiki] (includes [tutorials][tutorials])
- [**Symbols**][symbols]
- [**Tools**][tools]

You can find us on [Discord (pret, #pokered)](https://discord.gg/d5dubZ3).

For other pret projects, see [pret.github.io](https://pret.github.io/).

[wiki]: https://github.com/pret/pokeyellow/wiki
[tutorials]: https://github.com/pret/pokeyellow/wiki/Tutorials
[symbols]: https://github.com/pret/pokeyellow/tree/symbols
[tools]: https://github.com/pret/gb-asm-tools
[ci]: https://github.com/pret/pokeyellow/actions
[ci-badge]: https://github.com/pret/pokeyellow/actions/workflows/main.yml/badge.svg

### Native CGB overworld sprite colours

Each map sprite picture ID has a palette assignment in
`data/sprites/overworld_palettes.asm`. Its default `PAL_OW_*` palette is
independently editable in `color/data/yellow_individual_sprite_palettes.asm`
without affecting battle portraits or background palettes. You can instead
assign any existing `PAL_*` CGB base palette (for example `PAL_AGATHA`),
one of the extra overworld palettes, or `OVERWORLD_PAL_MAP_DEFAULT`.

The engine assigns hardware OBJ slots at map load and shares slots when
the four RGB colours are identical. Seven different palettes can be loaded
per map, including the player and following Pikachu; OBJ slot 4 is reserved
for effects. Sprites beyond this limit use slot 0 (the player palette).
Palette fades retain the active allocation. No sprite palette lookup or
RGB conversion is performed during ordinary walking.
