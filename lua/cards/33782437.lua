-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33782437, "One Day of Peace", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each player draws 1 card, and neither player takes damage until the end of the opponent's next turn.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
