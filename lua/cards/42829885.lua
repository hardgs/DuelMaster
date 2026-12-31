-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42829885, "The Forceful Sentry", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Look at your opponent's hand. Select 1 card among them and return it to his/her Deck. The Deck is then shuffled.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
