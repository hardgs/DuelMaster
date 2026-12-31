-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37576645, "Reckless Greed", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Draw 2 cards and skip your next 2 Draw Phases.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
