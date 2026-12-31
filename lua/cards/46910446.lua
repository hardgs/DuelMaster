-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46910446, "Chthonian Alliance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The equipped monster gains 800 ATK for each other face-up monster on the field that has the same name it does.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
