-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83968380, "Jar of Greed", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
