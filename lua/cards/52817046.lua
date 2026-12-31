-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52817046, "Mind Wipe", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only if your opponent has 3 or less cards in their hand. Your opponent adds their hand to the Deck and shuffles it, then draws the same number of cards they added to the Deck.",
    condition = function(g) return #g:hand(g.opponent) <= 3 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
