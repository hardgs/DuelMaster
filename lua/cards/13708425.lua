-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13708425, "Flare Resonator", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "A Synchro Monster that used this card as a Synchro Material gains 300 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
