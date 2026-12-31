-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89621922, "Neo-Spacian Flare Scarab", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 400 ATK for each Spell/Trap your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
