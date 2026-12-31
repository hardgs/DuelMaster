-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18430390, "Winged Rhynos", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when a Trap Card is activated (except during the Damage Step): You can return this face-up card from the field to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
