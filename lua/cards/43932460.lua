-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43932460, "Naturia Landoise", function(c)
  c:ignition{
    range = { "hand" },
    description = "While this card is face-up on the field, you can send 1 Spell Card from your hand to the Graveyard to negate the activation of an Effect Monster's effect and destroy it.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
