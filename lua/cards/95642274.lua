-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95642274, "The Humble Sentry", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal your hand, choose 1 card, and shuffle it into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
