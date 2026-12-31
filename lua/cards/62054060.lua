-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62054060, "Sage of Stillness", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle, your opponent cannot activate Trap Cards during the next turn.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "trap", dur = "end_turn" })
    end,
  }
end)
