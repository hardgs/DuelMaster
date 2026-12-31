-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9418365, "Bujin Hirume", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card, which was Summoned this way, is destroyed by your opponent's card (by battle or card effect), and sent from your side of the field to your Graveyard, and both players have a hand: You can discard 1 card, then your opponent discards 1 card.",
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "opponent", n = 1 })
    end,
  }
end)
