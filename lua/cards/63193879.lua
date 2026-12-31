-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63193879, "Saber Shark", function(c)
  c:ignition{
    range = { "monster" },
    description = "Up to twice per turn: You can target 1 Fish-Type monster on the field, then activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Increase its Level by 1.", "Reduce its Level by 1. You cannot Special Summon any monsters during the turn yo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
      end
    end,
  }
end)
