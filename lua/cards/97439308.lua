-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97439308, "Chaos Greed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Draw 2 cards from your Deck.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
