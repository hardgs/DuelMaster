-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70832512, "Absolute Crusader", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a Level 5 or higher monster(s) is Special Summoned: Tribute this face-up card; destroy that Level 5 or higher monster(s).",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
