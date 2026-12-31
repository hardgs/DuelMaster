-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11830996, "Ancient Leaf", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have 9000 or more Life Points, you can pay 2000 Life Points to draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
