-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50357013, "Tokusano Shinkyojin", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send monster(s) from your hand and/or face-up field to the GY whose total Levels equal 10; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
