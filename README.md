# MC CraftOS 1.8

ComputerCraft turtle programs for CraftOS 1.8: a quarry that measures its depth from bedrock
and a tree farm. Copy the `.lua` files into the turtle's computer directory and run the one
you want by name.

## Scripts

- `main.lua` walks to a starting chest, descends to bedrock to record the offset in
  `settings.conf`, then mines its way back to the surface. It refuels when the level drops
  below 1000.
- `mine.lua` is a standalone 25×25 quarry. Progress is saved in `direction.log` and unwanted
  blocks are dropped as it goes.
- `ender_mine.lua` refuels the turtle to 1000 and does nothing else.
- `tree.lua` is aTreeFarm 1.04 by Kaikaku (2018-01-07), included unmodified. Run it and
  follow the on-screen setup.
- `move.lua`, `utils.lua` and `debug.lua` hold the helpers the scripts above share.
