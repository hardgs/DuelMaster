-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74191942, "Painful Choice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 5 cards from your Deck and show them to your opponent. Your opponent selects 1 card among them. Add that card to your hand and discard the remaining cards to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
