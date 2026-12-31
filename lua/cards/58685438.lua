-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58685438, "Bicorn Re'em", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard as a Synchro Material Monster for a Synchro Summon, send the top 2 cards from your opponent's Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
