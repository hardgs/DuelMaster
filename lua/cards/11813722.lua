-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11813722, "Barkion's Bark", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only if you control a face-up \"Naturia\" monster. Your opponent cannot activate Trap Cards this turn.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "trap", dur = "end_turn" })
    end,
  }
end)
