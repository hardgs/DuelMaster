-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26223582, "Buerillabaisse de Nouvelles", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can excavate the top 5 cards of your Deck, and if you do, you can add 1 excavated \"Nouvelles\" card to your hand, also shuffle the rest into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a card or effect is activated that targets this card on the field, or when this card is targeted for an attack (Quick Effect): You can Tribute this card and 1 Attack Position monster on either field, and if you do, Special Summon 1 Level 2 or 3 \"Nouvelles\" Ritual Monster from your hand or Deck.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "nouvelles" }, kind = "monster", level = 2, isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
