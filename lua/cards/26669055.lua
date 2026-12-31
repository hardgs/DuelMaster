-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26669055, "Sage of Silence", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle, your opponent cannot activate Spell Cards during the next turn.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "spell", dur = "end_turn" })
    end,
  }
end)
