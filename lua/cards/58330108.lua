-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58330108, "Gigarays Gandora the Dragon of Destruction", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay half your LP; apply 1 of these effects, depending on the number of \"Gandora\" monsters with different names in your GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Destroy all other cards on the field.", "2: Banish all other cards on the field.", "3+: Banish all other cards on the field and in the GYs." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
