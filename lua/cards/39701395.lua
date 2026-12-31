-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39701395, "Cards of Consonance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 Dragon Tuner with 1000 or less ATK; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
