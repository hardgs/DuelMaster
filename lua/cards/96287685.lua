-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96287685, "Jar Turtle", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time \"Jar of Greed\" is activated, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
