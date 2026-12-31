-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15001940, "Foie Glasya de Nouvelles", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can target up to 3 cards in any GY(s); shuffle them into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a card or effect is activated that targets a monster on the field, or when a monster is targeted for an attack (Quick Effect): You can Tribute 1 \"Nouvelles\" monster you control and 1 Attack Position monster on either field, and if you do, Special Summon 1 Level 5 or 6 \"Nouvelles\" Ritual Monster",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "nouvelles" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "nouvelles" }, kind = "monster", level = 5, isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
