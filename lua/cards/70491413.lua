-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70491413, "Surprise Chain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate only as Chain Link 2 or higher; apply the following effects, depending on the Chain Link number of this card, in sequence (skip over any that do not apply). You cannot activate this card if multiple cards/effects with the same name are in that Chain.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2+: Excavate the top cards of your Deck, equal to the Chain Link number of this ", "3+: Send the top card of your Deck to the GY.", "4+: Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
