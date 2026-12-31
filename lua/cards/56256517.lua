-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56256517, "Ledger of Legerdemain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 3 cards from the top of your Deck, face-down. During your 3rd Standby Phase after this card's activation, add all 3 cards to your hand.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 3, max = 3 } } })
    end,
  }
end)
