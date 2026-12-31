-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26834022, "Disarm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "Return 1 \"Gladiator Beast\" card from your hand to the Deck, and negate the activation and effect of a Spell Card, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "gladiator beast" }, race = "Beast" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
