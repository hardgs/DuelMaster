-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63142001, "Batteryman AA", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If all \"Batteryman AA\"(s) you control are in Attack Position, this card gains 1000 ATK for each. If all \"Batteryman AA\"(s) you control are in Defense Position, this card gains 1000 DEF for each.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 1000 })
    end,
  }
end)
