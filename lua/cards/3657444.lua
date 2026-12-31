-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3657444, "Cyber Valley", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can use 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When this card is targeted for an attack by an opponent's monster: You can banis", "You can target 1 face-up monster you control and this card; banish both that tar", "You can target 1 card in your GY; banish both this card and 1 card from your han" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
    end,
  }
end)
