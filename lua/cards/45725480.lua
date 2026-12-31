-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45725480, "Sacred Sword of Seven Stars", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 Level 7 monster from your hand or face-up from your side of the field; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
