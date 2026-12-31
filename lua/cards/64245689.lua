-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64245689, "Meliae of the Trees", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card, then activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 Plant-Type monster from your Deck to the Graveyard.", "Target 1 Plant-Type monster in your Graveyard; Special Summon that target in fac" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
