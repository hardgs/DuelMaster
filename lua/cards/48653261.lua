-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48653261, "Guard Penalty", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 monster on the field. If it is changed to Defense Position this turn, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
