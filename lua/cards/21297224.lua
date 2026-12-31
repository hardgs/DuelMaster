-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21297224, "Hysteric Fairy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Tribute 2 monsters on your side of the field to increase your Life Points by 1000 points.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 2 } } })
    end,
  }
end)
