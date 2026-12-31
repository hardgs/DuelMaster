-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87046457, "Overdoom Line", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a Plant-Type monster(s) is Special Summoned from the Graveyard to your side of the field: It gains 1000 ATK while this card is face-up on the field. Destroy this card during your 2nd End Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
