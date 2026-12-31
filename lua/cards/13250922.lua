-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13250922, "Anteatereatingant", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can destroy 1 Spell or Trap Card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
