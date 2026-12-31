-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33822112, "Trirealm Rift Savage Storms", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: Banish (face-down) 7 cards from the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card and 1 \"Trirealm Rift\" card in your hand; banish both those cards (face-down), and if you do, draw 2 cards.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
  c:quick{
    range = { "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can shuffle 1 of your face-down banished \"Trirealm Rift\" monsters into the Deck, then you can shuffle 1 monster your opponent controls with the same Attribute as that monster into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { names = { "trirealm rift" }, kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
