<a name="readme-top"></a>

<h1 align="center">
  <br> NoitaComplexeItemTemplate <br>
</h1>

<div align="center">
  <h4>
    <a href="#about">About</a> |
    <a href="#requirements">Requirements</a> |
    <a href="#installation">Installation</a> |
    <a href="#usage">Usage</a> |
    <a href="#file-structure">File structure</a> |
    <a href="#references">References</a> |
    <a href="#contributing">Contributing</a> |
    <a href="#license">License</a>
  </h4>
</div>

<br>

### :package: A template for creating a throwable inventory item in Noita.

## Table of Contents

- [About](#about)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [File structure](#file-structure)
- [References](#references)
- [Contributing](#contributing)
- [License](#license)

## About

_NoitaComplexeItemTemplate_ is a project aimed at helping Noita modders create their own
throwable items. It provides a basic, commented template you can use as a starting
point.

It reuses the mechanic of the game's **Kammi / Safe Haven**: an inventory item that,
a couple of seconds after being **thrown**, plays a glowing aura and then raises a
small **cabin** around where it landed. As configured, the cabin ("Pocket Cabin")
is furnished differently from the Kammi - a bunk bed, dresser, chair and a small
**animated television** (a glowing, flickering CRT), plus a **treasure chest** - and
a handful of **healing bolts** bounce
around inside, scaled to the player's maximum HP. When the mod is enabled, one copy
of the item is placed next to the player at spawn so you can try it right away.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

### Features

- A pickable, throwable item built on `base_item_projectile`.
- A throw hook (`script_throw_item`) that records the throw time and player HP.
- A per-frame timer that plays a buildup aura, then spawns a cabin, furniture and a reward.
- A healing reward that scales with the player's maximum HP.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Requirements

1. A good text editor (e.g., VSCode, Notepad++, Sublime Text, Vim)
2. A reliable image editor (e.g., Aseprite, GIMP, Paint.net, Photoshop) - to draw
   the item sprite (and, optionally, a custom cabin pixel scene).

- First of all, if you want to create a mod for the game Noita, you'll need to start
  by extracting the game's data files by following the procedure outlined at this
  link: https://noita.fandom.com/wiki/Modding#Getting_Started

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Installation

1. Copy or clone this folder into your `Noita/mods/` folder.
2. Launch Noita, open the Mods menu, and enable `NoitaComplexeItemTemplate`.
3. Start a new game: the item appears next to the player. Pick it up and throw it.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Usage

A step-by-step tutorial is available in the project [Wiki](../NoitaComplexeItemTemplate.wiki)
(Project Structure, Item Entity, Throw and Spawn Scripts, Building and Furniture,
Sprite and Reward, Appearance Effect).

1. Edit `files/items/item_template.xml` to change the item itself (sprite, glow,
   thrown particles, name).
2. Edit `files/items/item_template_spawn.lua` to change what appears: the timing,
   the cabin (`building.xml`), the furniture list and the reward.
3. Reshape the cabin by repainting the local PNGs in `files/items/building/`
   (materials / visual / background, kept the same size and aligned).
4. Restyle the interior: the four local pieces in `files/items/furniture/` (repaint
   their `gfx/*.png`, or copy a `.xml` to add a fifth piece).
5. Edit `files/items/effects/cabin_buildup.xml` to recolour the appearance aura
   (`emitted_material_name`) or reshape its animation PNG (see wiki chapter 6).

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## File structure

```
NoitaComplexeItemTemplate/
├── data/                                (empty; only for overriding base game files)
├── files/
│   └── items/
│       ├── item_template.xml            the throwable item entity (edit this)
│       ├── item_template.png            the item sprite
│       ├── item_template_throw.lua      runs when the item is thrown
│       ├── item_template_spawn.lua      timer: aura, then cabin + furniture + reward
│       ├── building.xml                 the cabin pixel scene (points at local PNGs)
│       ├── building/                    local cabin graphics (materials/visual/background)
│       ├── furniture/                   four local furniture entities + gfx/ sprites
│       └── effects/                     local appearance aura (image emitter)
│           ├── cabin_buildup.xml        the emitter entity (recoloured: blue)
│           └── cabin_buildup_emitter.png   its animation image (shape + timing)
├── init.lua                             registers the name and hands the item to the player
├── mod.xml                              mod metadata
├── LICENSE
└── README.md
```

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## References

- The modding section of the Noita wiki: https://noita.fandom.com/wiki/Modding
- Kammi item: https://noita.fandom.com/wiki/Kammi
- Reference files: `data/entities/items/pickup/safe_haven.xml` and
  `data/scripts/items/safe_haven_spawn.lua`
- Lua API documentation: `tools_modding/lua_api_documentation.txt`

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Contributing

To contribute:
1. Fork the repository.
2. Create a new branch: git checkout -b [branch-name].
3. Make your changes and commit them: git commit -m '[commit-message]'.
4. Push to the original branch: git push origin [project-name]/[location].
5. Create the pull request.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## License

The tutorial text in this project is released under the [MIT license](/LICENSE) © [NoitaModSDK](https://github.com/NoitaModSDK).

**Note:** The item and entity code is taken directly from the game files and is not
covered under this license. All rights for the game code belong to the original
creators of Noita.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Disclaimer

- This project is a fan-made tool and is not officially associated with or endorsed by © [Nolla Games](https://nollagames.com/), the creators of Noita.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>
