-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91862578, "Enraged Muka Muka", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains 400 ATK and DEF for each card in your hand.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
