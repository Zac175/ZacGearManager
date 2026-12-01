# Zac's Gear Manager

Readycheck's gear manager as an addon of its own, for Classic Era, TBC Anniversary and WoW Forever.

Type `/zgm` to open it.

## What it does

- **Gear sets** with buttons you can put anywhere and dock together, and menus on the character sheet's slots.
- **Automatic sets** by stance, form or spec.
- **Lazy mode**: a boss set and a trash set. Targeting a boss in any raid puts the boss set on; the trash set goes
  back on after the fight.
- **Trinket auto-swap** by priority.
- **Speed swaps and hotswap macros**: `/zgm equip(Item,slot)` and `/zgm gearset <name>` work in macros and queue in combat.
- **Repair reminder.**
- **Import and export** of your sets and settings. A string made in Readycheck reads here and the other way round.

## With Readycheck

Readycheck has all of this built in. While Readycheck is switched on, this addon sleeps and does nothing. Leave it
ticked beside Readycheck and your gear sets carry over, both ways: whichever of the two you used last hands its sets
to the other at the next login. `/rc` works here and `/zgm` works in Readycheck, so macros keep working.

It is built from Readycheck's own files, so a fix in Readycheck reaches this addon with its next version.

## Install

Download the newest zip from [Releases](https://github.com/Zac175/ZacGearManager/releases/latest) and unpack it into your
`Interface\AddOns` folder. The folder must be named `ZacGearManager`.

## Help

Bug reports and suggestions: https://zacaddons.com/#/report?addon=gearmanager
