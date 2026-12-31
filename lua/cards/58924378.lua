-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58924378, "Wattcastle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Any monster that attacks a \"Watt\" monster loses 1000 ATK after damage calculation.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
    end,
  }
end)
