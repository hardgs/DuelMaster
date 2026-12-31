-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100464003, "Craydeath the Four Dimensional Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When the fourth attack of each turn is declared: You can make this card's ATK become 4000.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 4000 })
    end,
  }
  c:ignition{
    range = { "hand", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish up to 4 cards from your hand, then activate this effect based on the number banished (but you can only use each of these effects of \"Craydeath the Four Dimensional Dragon\" once per turn); \u{25cf} 1: Special Summon 1 Level 4 or lower monster from your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2: Banish 1 Level 4 or lower monster on the field.", "3: Send 1 DARK monster from your Deck to the GY.", "4: Draw 5 cards instead of 1 for your normal draw during your next Draw Phase." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "draw", n = 5, who = "me" })
      end
    end,
  }
end)
