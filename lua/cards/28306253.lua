-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28306253, "Angry Burger", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can reveal this card in your hand; add 1 \"Nouvelles\" monster from your Deck to your hand, and if you do, shuffle this card into the Deck.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nouvelles" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can Tribute 1 Attack Position monster on either field, and if you do, Special Summon 1 \"Hungry Burger\" with 2000 ATK from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "hungry burger" }, kind = "monster", atk = 2000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
