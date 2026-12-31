-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52040216, "Harpie's Pet Dragon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 300 ATK/DEF for each \"Harpie Lady\" on the field.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
