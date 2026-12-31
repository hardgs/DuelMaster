-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58761791, "Shipping Error", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When a card or effect is activated that includes an effect that adds a card(s) from the Deck to the hand: The activated effect becomes \"Your opponent takes 1 card from their Deck for you to add to your hand, and you must keep that card revealed.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase of this turn, shuffle it into the Deck, and if you do, draw 1 card\".",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
