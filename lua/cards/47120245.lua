-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47120245, "Noble Knight Borz", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While equipped with a \"Noble Arms\" Equip Spell Card, this card becomes an Effect Monster with these effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can reveal 3 \"Noble Arms\" cards from your Deck, have your opponent randomly add 1 of them to your hand, and send the rest to the Graveyard.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
