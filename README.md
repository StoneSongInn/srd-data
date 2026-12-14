# srd-data

The fifth edition rules in the System Reference Document 5.2.1, as data: one JSON record per line in [`srd-5.2.1.jsonl`](srd-5.2.1.jsonl), in [Tome's rules data format](https://github.com/StoneSongInn/tome/blob/main/docs/data-format.md).

To use it in [Tome](https://github.com/StoneSongInn/tome), download the file and choose it on the start screen.

## What it contains

Only material from the System Reference Document 5.2.1:

- **Entries:** only those in the SRD 5.2.1 (339 spells, 12 classes, 12 subclasses, 17 feats, 9 species, 4 backgrounds and so on), under their SRD names.
- **Text:** every sentence was checked against the text of the official SRD 5.2.1 PDF (`SRD_CC_v5.2.1.pdf`, SHA-256 `8974902d109d6e63672d7c490bde9ccf052410503d9cfa768237154fbc5e3d87`), comparing letters and digits only. Any paragraph, list item or table row with a sentence not found in the PDF was removed. Some entries therefore have shorter text, or none.
- **Numbers and lists** (spell slots, prices, weights, damage, proficiencies) are game mechanics, kept as given.

- **Starting equipment** (`starting_equipment` records) was added on 2026-12-12, transcribed from the "Starting Equipment" of each class and the "Equipment" of each background in the same PDF. A "Holy Symbol" is a choice of its SRD forms (Amulet, Emblem, Reliquary), and a focus written as "Arcane Focus (crystal)" is that item with the focus as its note.
- **Multiclassing and Ability Score Improvements** were added on 2026-12-12 from the same PDF: each class's Primary Ability (`primary_abilities`), the proficiencies of its "As a Multiclass Character" list (`multiclass_*`), and a General feat (`"feat": "general"`) at each level of its features table with "Ability Score Improvement".
- **Spells from feats** were added on 2026-12-13 from Magic Initiate's text in the same PDF: two cantrips and one level 1 spell, always prepared and cast once a long rest without a slot, from the Cleric, Druid or Wizard list, with Intelligence, Wisdom or Charisma (`spell_*` fields).
- **Skilled** gained `proficiency_choices: 3` on 2026-12-13, from its text in the same PDF.
- **Limited uses** (`uses`, `uses_ability`, `uses_per_level`, `uses_name`, `uses_reset`, `uses_short_from`) were added on 2026-12-13 to the 23 class features and the feat (Boon of Fate) that have them. They are the numbers Tome's sheet already used (its SRD 5.2.1 table), checked against the feature texts here; the steps by level that the texts leave to a class table (Rages, Channel Divinity, Wild Shape, Favored Enemy) come from that table. On 2026-12-13 every step by level (those, and Second Wind, Action Surge, Indomitable, Focus Points and Sorcery Points) was checked against the class Features tables of the same PDF, and all agree.
- **Species traits with limited uses** (`species_trait` records) were added on 2026-12-13 from the species texts of the same PDF: Breath Weapon, Stonecunning, Giant Ancestry and Adrenaline Rush (as many as the Proficiency Bonus), Draconic Flight and Large Form (once a long rest, from character level 5) and Relentless Endurance (once a long rest).
- **The Warlock's Pact Magic slots** were added to its `class_level` rows on 2026-12-13, from the Warlock Features table of the same PDF (Spell Slots and Slot Level).
- **Unarmored Defense** (Barbarian and Monk) gained `unarmored_ac`, and the Monk's `unarmored_no_shield`, on 2026-12-13, from the feature texts of the same PDF.
- **Fast Movement, Roving, Unarmored Movement and Draconic Resilience** gained `speed_bonus`, `speed_unless`, `hp_per_level` and `unarmored_ac` on 2026-12-13, from the same PDF (Unarmored Movement's steps from the Monk Features table).
- **Primal Champion and Body and Mind** gained `raises`, `raise_by` and `raise_max` on 2026-12-13, from the same PDF: two scores +4, to at most 25.
- **The Human's Skillful and Versatile** were added on 2026-12-13 from the same PDF: one skill of the player's choice (`skill_count`) and an Origin feat (`feat_category`).

The file was generated on 2026-12-08 by a script that isn't kept, then extended as listed above in Tome's repository (`tests/data/`). This repository starts from that copy.

## Changing it

- **SRD 5.2.1 only.** Every name, number and sentence must come from the SRD 5.2.1. Nothing from any other book, no campaign settings and no homebrew.
- **Say where it comes from.** A pull request names the part of the SRD it transcribes or corrects.
- **Check it.** With a copy of Tome beside this folder: `node ../tome/scripts/lint-data.js srd-5.2.1.jsonl`. CI runs the same check, with the version of Tome named in `.github/workflows/ci.yml`.

The format and its checks belong to Tome: propose changes to them there.

## License and attribution

This work includes material from the System Reference Document 5.2.1 ("SRD 5.2.1") by Wizards of the Coast LLC, available at https://www.dndbeyond.com/srd. The SRD 5.2.1 is licensed under the Creative Commons Attribution 4.0 International License, available at https://creativecommons.org/licenses/by/4.0/legalcode.

The data is under the same license, [CC-BY-4.0](LICENSE). The file's first record (`"kind": "source"`) carries the attribution. **Changes made:** the material was converted into Tome's data format, split into one record per entry, and some text was removed (see above).

This is an independent project, not affiliated with, endorsed, sponsored or approved by Wizards of the Coast LLC. The material is provided as-is, without warranty.
