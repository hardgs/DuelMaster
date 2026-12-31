-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79371769, "Laundry Trap", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Chain, if a monster(s) is Normal or Special Summoned to your field (except during the Damage Step): You can send the top card of your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from your Deck to the GY by a card effect: You can target 1 card in your GY that was sent there this turn, except \"Laundry Trap\"; add it to your hand, but until the end of your next turn after this effect resolves, you cannot activate cards, or the effects of cards, with its nam",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "laundry trap" }, kind = "trap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
