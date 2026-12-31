-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63422098, "Giganticastle", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains 200 ATK and DEF for each non-Tuner Synchro Material Monster used to Synchro Summon this card.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
