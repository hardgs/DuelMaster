-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58995660, "Early Palm Gets the Win", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "Once per turn, when an attack is declared involving your monster: You can roll a six-sided die and apply this effect to that monster you control based on the result until the end of this turn. If you activated this effect when an attack was declared involving 2 monsters in the same column, you choos",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
