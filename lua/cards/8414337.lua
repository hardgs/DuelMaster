-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8414337, "Dust Storm of Gusto", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent cannot activate cards or effects when \"Gusto\" monsters you control declare their attacks this turn.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
