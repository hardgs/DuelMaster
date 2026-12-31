-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95113856, "Phantom Fortress Enterblathnir", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card, then activate 1 of these effects; \u{25cf} Banish 1 card your opponent controls.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 random card from your opponent's hand.", "Banish 1 card from your opponent's GY.", "Banish the top card of your opponent's Deck, face-up." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
