-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10282757, "Planckton", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Apply these effects until the end of this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Rank 3 or lower Xyz Monsters gain 500 ATK and DEF.", "Rank 4 or higher Xyz Monsters cannot attack." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
    end,
  }
end)
