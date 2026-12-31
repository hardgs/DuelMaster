-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79407975, "Rainbow Dark Dragon", function(c)
  c:ignition{
    range = { "banished" },
    description = "You can banish all other DARK monsters from your field and GY; this card gains 500 ATK for each card banished this way.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
