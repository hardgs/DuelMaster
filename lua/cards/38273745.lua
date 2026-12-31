-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38273745, "Evilswarm Ouroboros", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card, then activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 card your opponent controls; return that target to the hand.", "Send 1 random card from your opponent's hand to the Graveyard.", "Target 1 card in your opponent's Graveyard; banish that target." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "field", who = "opponent", filter = {} } })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "grave", who = "opponent", filter = {} } })
      end
    end,
  }
end)
