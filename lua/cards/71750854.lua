-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71750854, "Bomber Place", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain (Quick Effect): You can pay 600 LP, then activate 1 of these effects; \u{25cf} If you control 6 monsters with different Levels (1, 2, 3, 4, 5, and 6): Choose 1 face-up monster your opponent controls with a Level, and destroy all other monsters your opponent controls with the same Level/Rank/",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Choose 1 face-up monster you control with a Level, and destroy all of your oppon" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
