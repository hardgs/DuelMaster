-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33455338, "Maniacal Servant", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn during your opponent's Standby Phase, you can remove from play any number of DARK monsters from your Graveyard. This monster gains 500 DEF for each monster you removed, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 500 })
    end,
  }
end)
