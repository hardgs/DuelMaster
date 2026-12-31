-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63516460, "Mystical Wind Typhoon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only as Chain Link 3 or higher. Destroy 1 Spell or Trap Card on the field. You cannot activate this card if multiple cards/effects with the same name are in that Chain.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
