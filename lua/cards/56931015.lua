-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56931015, "Gravity Behemoth", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can destroy all Field Spell Cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell", isFieldSpell = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
