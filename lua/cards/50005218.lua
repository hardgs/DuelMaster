-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50005218, "Sky Striker Airspace - Area Zero", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 other card you control; excavate the top 3 cards of your Deck, and if you do, you can add 1 excavated \"Sky Striker\" card to your hand, also shuffle the rest into the Deck, then, if you excavated a \"Sky Striker\" card, send the targeted card to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in the Field Zone is sent to the GY by a card effect: You can Special Summon 1 \"Sky Striker Ace\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sky striker ace" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
