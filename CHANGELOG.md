# ConfigManager

## Next version (not released yet)

### Fixed
- WoW Forever: the addon now also ships a `ConfigManager_Camelot.toc`. Some Forever clients only list addons that have one, so the addon could be missing from the in-game addon list.

## 1.0.5

- In-game addon list: the addon now has a category, so it is grouped with similar addons (translated into the six interface languages).

## 1.0.4

### Look
- The version number is shown at the bottom of the main window.

## 1.0.3

### New
- **Manager family bar** in the settings is clickable: opens the other installed Manager addons.

## 1.0.2

### New
- **Edit Mode layout** as a new section of export, import and profiles. ConfigManager uses Blizzard's own layout string (the same as Edit Mode's Import/Export) and imports it as a new account layout – it never stores frame positions itself and leaves the data of Edit Mode extensions alone. Not applied when a profile is loaded on a spec switch (off by default there). Clients without Edit Mode skip it.
- Manager family line in the settings.

### Look
- Buttons grow with their (translated) text; own scrollbar in the import/export text field instead of Blizzard's.

## 0.9.2

### Improved
- **Less memory churn.** The automatic backup of the current spec (bindings, action bars, macros, settings, chat) was rebuilt after every binding or action bar event. It is now rebuilt only when bindings, action bars or macros have really changed. Measured before the change: about 27 MB reported, of which only 1.3 MB remained after a garbage collection. Less garbage means less work for the garbage collector and fewer micro stutters.

## 0.9.1

### New
- **Macros keep working after a language switch.** Macros store spell and item names as text, so they break when the game language is changed (a Blizzard limitation). ConfigManager now remembers which spell or item every macro name stands for. After switching the language it offers to translate all macros into the new language (with preview and a backup first). Works for `#showtooltip`, `/cast`, `/use`, `/castsequence`, `/castrandom`, `/userandom`, `/cancelaura`, `/equip` and `/equipslot`, including conditions and spell ranks. Player and NPC names and chat text are left as they are.
- `/cfgm translatemacros` runs the translation manually.
- Exported macros carry the spell and item IDs, so importing into a client with another language translates them automatically.

### Note
- ConfigManager has to see your macros once in the old language (one login with 0.9.1 is enough) before it can translate them.

## 0.9.0

### New
- **Class and spec presets** for all 27 talent trees (28 presets: Feral as cat and as bear). Each fills the action bars (rotation on bar 1, cooldowns on Shift, utility on Ctrl, pets and conjured items on Alt, plus stance and form bars) and sets matching key bindings. Spell choice based on the Icy Veins TBC spell summaries, cross-checked with Wowhead. Spells are placed by name, so the highest known rank is used; unknown spells are skipped.
- Spec suggestion: the Tank / Healer / DPS buttons load the preset of your class for that role.
- `/cfgm checkpresets` lists preset spells the character doesn't know yet.
- **Compressed export strings** (deflate via LibDeflate, or the game's own codec where available). Same format on every client; old strings still import.
- **Choose what a profile loads:** section selection for loading profiles (spec switch, menu, profile manager).
- **Account / character bindings:** button in the main window to switch where key bindings are saved.
- Macro icons that don't exist on the target client are replaced with the question mark.
- Scroll bar in the list view.
- One **Import / Export** button in the header instead of two (both share one dialog).
- Profile manager explains that only the last 5 backups are kept.
- Keyboard dialog: layout and size are asked for instead of guessed from the client language; five sizes (100 %, TKL, 75 %, 65 %, 60 %), F-row as a separate option, ISO Enter key. Changeable at any time.

### Fixed
- 65 % and 75 % ISO keyboards: Page Down no longer overlaps the Enter key.
- List view: rows no longer extend below the table; the number of rows follows the window size and UI scale.
- Import dialog: the "Key bindings are saved" note is no longer hidden behind the buttons.
- Keyboard view: the layer statistics line no longer runs into the key detail panel.

### Known limitations
- Gamepad bindings are not supported yet (planned).
- Settings of other addons are not copied yet (planned).
