-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55001420, "Arcane Archer of the Forest", function(c)
  c:ignition{
    range = { "monster" },
    description = "By Tributing 1 Plant-Type monster on your side of the field, destroy 1 Spell or Trap Card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
