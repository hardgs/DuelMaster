-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9064354, "Dark Factory of More Production", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 monster from your hand or field to the GY; draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
