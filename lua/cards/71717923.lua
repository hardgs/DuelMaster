-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71717923, "Mormolith", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 face-up EARTH monster to destroy all face-up monsters with DEF equal to or less than the ATK of the Tributed card.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "EARTH", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
