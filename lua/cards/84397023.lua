-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84397023, "Level Conversion Lab", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 monster in your hand and show it to your opponent, then roll a six-sided die. If the result is 1, send the selected monster to the Graveyard. If the result is 2-6, the Level of the selected monster becomes equal to the result until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
