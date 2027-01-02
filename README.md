# titan.tf fork of Slender Fortress Modified Versions

The branch `titan` is the Slender Fortress that runs on the titan.tf servers: upstream
[1.8.0 Alpha 2.73d](https://github.com/Mentrillum/Slender-Fortress-Modified-Versions/tree/7bc3ade024d3248aa8f0444a57f717e89e41a031)
(commit 7bc3ade0) with the changes below, made by titan.tf in December 2026. The other branches are
upstream's. Slender Fortress is by KitRifty, Kenzzer and Mentrillum; their README follows this part. The
licence is upstream's GPL-3.0 (`LICENSE`), for our changes too.

## What differs from upstream

[Compare with upstream](https://github.com/titantf/Slender-Fortress-Modified-Versions/compare/7bc3ade024d3248aa8f0444a57f717e89e41a031...titan)
shows every change.

- `rtv` starts the boss pack vote before the map vote, once per map. `sf2_boss_profile_pack_rtv` sets it:
  0 nothing, 1 only a chat tip, 2 the vote (default).
- A boss with proxy models for each difficulty no longer hangs the server while it reads the boss files.
- A boss pack vote started from the server console shows to players.
- Bots do not count in the special round vote, or when everyone in the round asks for Nightmare.
- `sm_sf2_force_escape` checks the player it is used on.
- `sm_sf2_nopoints` changes the player it is used on. `!sltutorial` and its short names open the help menu, and the player
  commands answer in the server console.
- Chat lines carry `[SF2]` and go through the message hooks, so another plugin can restyle them. Lines
  about the round for one player (the camping warning, for example) have no tag and are written to the log.
- The text for a player who is away goes out once a second, not on every tick, and not to bots.
- At a round start the players' weapons change over some ticks, not all in one, and hooks on weapons stay in place, so the
  server no longer freezes for a moment.
- A new round's players come in one tick after the game cleans the map, and each of them respawns once, not twice.
- A boss that looks for a hidden spot takes out the spots it cannot use, so it appears when one is free. Its idle time
  after a spawn is the one of the round's difficulty.
- Special rounds: MODified Bosses brings the Hyper Snatcher when no pack has an admin boss. Hard and Insane rounds keep
  their difficulty when nobody votes. Double Players needs somebody who waits, Escape Tickets and Last Resort need an exit,
  and 2Double adds a boxing boss on a boxing map.
- MODified Bosses is not drawn in a round whose boss somebody chose (`sf2_boss_profile_override`): it would remove that boss.
- A boss that staff choose while the server still waits for players comes in round 1. A choice left from the last map is gone.
- Multi Effect: the 9001 damage or the heal that one player rolls does not count for the others in the same swing, and the
  heal gives the damage of the swing, not always 450 health.
- A player caught by a hallucination goes back alive, also when the fake boss is gone before the camera ends.
  They count as alive in the round while the camera runs.
- The camping distance to a boss works in units, traps are counted anew each round, and the PvP entity search runs only
  while somebody is in PvP.
- A player who is made a Proxy without being asked reads that they are one. An escaped player no longer reads "Escape!", and
  the boss health on a boxing map leaves the text of a player who is away alone.
- Menus have the right titles and a space after `[SF2]`, a pick in the Queue List or Current Bosses keeps the list open, and
  the names of special rounds are no longer cut at 63 letters.
- "Toggle hints" in `!slsettings` stops the hints. The Festive Gloves of Running Urgently and the Bread Bite give the same
  sprint speed as the Gloves of Running Urgently.
- A stuck boss that was moved to a free place stays. It was removed in the same moment.
- A player who leaves during a public death cam no longer leaves a second copy of the boss on the map. "Make Proxy" in the
  admin menu looks at the chosen player, not at the staff member.
- Boss music can start again when its file ends: "repeat" "1" in `sound_chase_music`, `sound_chase_visible`,
  `sound_alert_music` or `sound_idle_music` of a boss file. Without it, a file with no loop in it plays once in a chase.
- Admin commands: `sm_sf2_spawn_all_bosses` works again after its admin left or the map changed. A wrong number in
  `sm_sf2_set_difficulty` or `sm_sf2_force_special_round` is refused, not announced. `sm_sf2_force_proxy` gives the real
  reason. The boss commands that need a player say so in the server console.
- `!slafk on` also works for a player who already counts as away.
- Bosses hear swings, hits and reloads, not every small sound of a player, such as the "denied" beep.
- A boss that may not teleport (a boss maker flag, a slaughter run map) keeps that rule when it spawns again.
- A statue on an endless chase map looks for a new player when its target escaped, and it walks also when a boss that was
  removed during its entrance had its slot before.
- A boss that starts to move again after a stand no longer jumps to another place as if it were stuck.
- `sm_sf2_reloadprofiles` keeps the boss pack of the map and the vote for the next one.
- An attack without `damage_vs_props` does its normal damage to props and buildings, not 0.
- While a player is in the round, all bots together take at most a quarter of the pages, and never the last one
  (`sf2_bot_page_share`). A player who is away while a bot plays for them counts as a bot.
- From upstream after 7bc3ade0: `new CBaseNPC()` (286b3821), which the CBaseNPC 1.15 include expects.
- `include/morecolors.inc` is in the repository (More Colors 1.9.1 by Dr. McKay), because the chat change is in it.

titan.tf's boss packs, settings and gamedata are not here. They are in
[titantf/titan](https://github.com/titantf/titan/blob/main/docs/game/SLENDER.md), and so are our issues.

## Build

The workflow `Build plugin` compiles `sf2.smx` on each push to `titan` and keeps it as an artifact of the
run. `.github/workflows/build.yml` names the compiler and the includes it needs, with their versions.

## Take in upstream work

1. Merge the upstream commit or release into `titan`. Do not rebase or force-push: titantf/titan builds from a
   fixed commit of this branch.
2. Check that `Build plugin` passes, and update the list above.
3. Put the new commit in titantf/titan. Until then nothing changes on the servers.

---

Current developer: [Mentrillum](https://steamcommunity.com/id/Mentrillum/)

New versions programmer: [Kenzzer](http://steamcommunity.com/id/Benoist3012/)

Original programmer: [KitRifty](https://github.com/KitRifty)

Special thanks to:

- x3m77rus + Blueberryy for making russian translations, and updating some part of the code to support more translation text.
- Blad3z for making Finnish translations.

# Slender Fortress Modified Versions

Since Kit is busy with his real life, Kenzzer is no longer working on SF2, I used the new versions to create the new modified versions to allow much more diversity to SF2.

![SF2M-Logo](https://user-images.githubusercontent.com/42941613/229934962-2e6ba294-ea21-4256-badc-77c9002a16fc.png)

Slender Fortress
================

A modification of Team Fortress 2 based on the game Slender: The Eight Pages.

Wiki, installation instructions, and more located here: https://github.com/Mentrillum/Slender-Fortress-Modified-Versions/wiki
