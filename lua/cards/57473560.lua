-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57473560, "Wightprince", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard: You can send 1\"Skull Servant\" and 1 \"The Lady in Wight\" from your hand and/or Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "skull servant", "the lady in wight" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish 2 \"Skull Servants\" and this card from your Graveyard; Special Summon 1 \"King of the Skull Servants\" from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { names = { "skull servants" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "king of the skull servants" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
