-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45960523, "Metaphys Daedalus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned by the effect of a \"Metaphys\" monster: You can banish all other face-up Special Summoned monsters on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    description = "If this card is banished, during the Standby Phase of the next turn: You can shuffle this banished card into the Deck; banish 1 \"Metaphys\" card from your Deck, except \"Metaphys Daedalus\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "metaphys" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
