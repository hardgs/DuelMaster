-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90122655, "Tenmataitei", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Your opponent cannot activate cards or effects in response to the activation of any monster effect activated by a monster that was Normal Summoned/Set.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
