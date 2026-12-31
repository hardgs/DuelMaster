-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61033809, "Trirealm Rift Havocs", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: Banish (face-down) 5 cards from the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:ignition{
    range = { "hand", "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; banish this card (face-down), and if you do, add 1 of your face-down banished \"Trirealm Rift\" cards to your hand, except a Level 5 monster.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a monster effect (Quick Effect): You can shuffle 1 of your face-down banished \"Trirealm Rift\" monsters with the same Attribute as that monster into the Deck, and if you do, negate that activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { names = { "trirealm rift" }, kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
