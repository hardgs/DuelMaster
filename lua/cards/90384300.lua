-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90384300, "Hypernova Burst", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish, face-down, from your hand and/or face-up field, 2 monsters that cannot be Normal Summoned; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
