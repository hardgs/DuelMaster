-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7153114, "Field Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Field Spell Cards on the field cannot be destroyed. Neither player can activate a new Field Spell Card. You can only control 1 \"Field Barrier\".",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
