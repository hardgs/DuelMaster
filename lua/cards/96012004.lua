-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96012004, "Lucky Chance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Once per Chain, if a monster effect is activated that tosses a coin once: Call heads or tails. If your call matches the coin toss for that monster effect, draw 1 card immediately after that effect resolves.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
