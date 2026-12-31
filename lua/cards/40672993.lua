-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40672993, "Lightning Rod Lord", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Neither player can activate Spell Cards during Main Phase 1.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
