-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7428507, "Trirealm Rift Gorging Gorge", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: Banish (face-down) 6 cards from the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:quick{
    range = { "hand", "grave", "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can reveal this card in your hand; banish this card (face-down), and if you do, Special Summon 1 of your face-down banished \"Trirealm Rift\" monsters, except a Level 6 monster.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } }, faceDown = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "trirealm rift" }, kind = "monster", level = 6, faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
