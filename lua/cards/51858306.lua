-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51858306, "Eclipse Wyvern", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard: Banish 1 Level 7 or higher LIGHT or DARK Dragon-Type monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Dragon", attribute = "LIGHT", kind = "monster", levelMin = 7 }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    description = "If this card is banished from your Graveyard: You can add the monster banished by this card's effect to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
