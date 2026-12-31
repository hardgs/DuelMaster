-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88975532, "Pitch-Black Warwolf", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Your opponent cannot activate Trap Cards during the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "trap", dur = "end_turn" })
    end,
  }
end)
