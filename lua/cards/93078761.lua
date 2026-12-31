-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93078761, "Diced Dice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Roll a six-sided die, and if you roll a 1 or 6, add 1 card from your Deck to your hand that requires a die roll. If you roll a number other than 1 or 6, roll it again, and apply the appropriate effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1 or 6: Return this card to the hand.", "2, 3, 4, or 5: Place this card on top of the Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
    end,
  }
end)
