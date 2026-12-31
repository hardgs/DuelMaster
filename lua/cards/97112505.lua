-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97112505, "Chronomaly Magella Globe", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; Special Summon 1 \"Chronomaly\" monster from your Deck, except \"Chronomaly Magella Globe\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "chronomaly" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY, except the turn it was sent there: You can banish 1 \"Chronomaly\" card from your GY, except \"Chronomaly Magella Globe\"; add this card to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "chronomaly" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
