-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76075810, "Throwstone Unit", function(c)
  c:ignition{
    range = { "monster" },
    description = "Tribute 1 Warrior-Type monster on your side of the field to destroy 1 face-up monster on the field whose DEF is equal to or less than the ATK of this card.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Warrior", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
