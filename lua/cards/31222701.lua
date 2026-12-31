-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31222701, "Wavering Eyes", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Destroy as many cards in each player's Pendulum Zones as possible, then apply these effects, in sequence, depending on the number of cards destroyed by this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1 or more: Inflict 500 damage to your opponent.", "2 or more: You can add 1 Pendulum Monster from your Main Deck to your hand.", "3 or more: You can banish 1 card on the field.", "4: You can add 1 \"Wavering Eyes\" from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 500, who = "opponent" })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 4 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "wavering eyes" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
