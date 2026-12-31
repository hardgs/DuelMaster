-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53519297, "Blackboost", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish 2 face-up \"Blackwing\" Tuner monsters you control; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
