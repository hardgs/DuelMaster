-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69632396, "Goblin Out of the Frying Pan", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Pay 500 Life Points. Negate the activation of a Spell Card and return it to the owner's hand.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
