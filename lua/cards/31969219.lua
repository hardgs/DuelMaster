-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31969219, "Baneshade", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up card your opponent controls; apply this effect based on the number of cards in their GY with that face-up card's name.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Destroy it.", "2: Banish it.", "3+: Banish it, also all cards with that name from your opponent's field and GY (" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
