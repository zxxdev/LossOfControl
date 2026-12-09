# Changelog

Changes in this fork of [Loss of Control](https://github.com/s0h2x/LossOfControl) by s0high.

## 2.1.0-fork.1

Based on the original after 2.1.0, with its spell additions up to [#11](https://github.com/s0h2x/LossOfControl/pull/11). The folder and the saved settings keep their names, so it installs over the original.

### Added

- Every rank of Kick, Pummel, Shield Bash, Spell Lock, Death Coil and Counterattack, and Gouge ranks 2 to 5. The game reports the rank that was cast, so a list with only rank 1 misses the rest.
- Engineering bombs and grenades: copper, bronze, iron, mithril, thorium, Dark Iron, Fel Iron, adamantite, saronite and cobalt, Hi-Explosive Bomb, The Big One, The Bigger One, M73 Frag Grenade, Frost Grenade and the Frag Belt.
- Turn Evil, Riposte, Nether Shock, both Unstable Affliction silences, Feral Charge (bear), Shattered Barrier, Freeze (Frozen Power) and Mind Amplification Dish.
- Pummel from the gorilla pet, a 2 second lockout.
- Listed in a "Zxx" group by addon managers that read `## X-Part-Of` from the .toc, such as ACP.

### Fixed

- Eight spells were listed twice with different types. Only the last entry counted, so the earlier one is removed and the names are corrected.
- 69133 shows as a silence, not a stun.
- The comments of 49704 and 52883 now say Entangling Roots and Frost Nova. Comments only label the entries, so what shows in the game does not change.

### Tests

- CI runs luacheck and a test that loads the spell list: no spell may be listed twice in the same table, every type must be one the addon can show, and every lockout must last more than 0 seconds. A release runs the same checks before it builds the zip.
