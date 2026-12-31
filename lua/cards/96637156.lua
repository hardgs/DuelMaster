-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96637156, "Musical Sumo Dice Games", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "At the start of your opponent's Battle Phase: If this card is in the Main Monster Zone, roll a six-sided die and move this card directly to that many (1 to 6) Main Monster Zones clockwise, and if a monster is already in that zone it moves to, attach that monster to this card as material. (Transfer i",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
