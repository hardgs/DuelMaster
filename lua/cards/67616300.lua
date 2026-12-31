-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67616300, "Chicken Game", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase: The turn player can pay 1000 LP, then activate 1 of these effects; \u{25cf} Draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy this card.", "Your opponent gains 1000 LP. Neither player can activate cards or effects in res" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
      end
    end,
  }
end)
