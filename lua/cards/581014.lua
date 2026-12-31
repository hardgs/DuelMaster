-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(581014, "Daigusto Emeral", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card, then activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 3 monsters in your GY; shuffle all 3 into the Deck, then draw 1 card.", "Target 1 non-Effect Monster in your GY; Special Summon that target." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
