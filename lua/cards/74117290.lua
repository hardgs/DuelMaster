-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74117290, "Dark World Dealings", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each player draws 1 card, then each player discards 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
