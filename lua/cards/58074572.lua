-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58074572, "Mooyan Curry", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Choose 1 player; that player gains 200 Life Points.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 200, who = "me" })
    end,
  }
end)
