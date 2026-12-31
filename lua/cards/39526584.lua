-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39526584, "Gift Card", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent gains 3000 Life Points.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 3000, who = "me" })
    end,
  }
end)
