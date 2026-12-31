-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98891840, "Gladiator Beast's Respite", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle 2 \"Gladiator Beast\" cards from your hand into the Deck, then draw 3 cards.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "gladiator beast" }, race = "Beast" }, n = { min = 2, max = 2 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
