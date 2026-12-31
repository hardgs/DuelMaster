-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82308875, "Number 7: Lucky Straight", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 Xyz Material from this card; roll a six-sided die twice and this card's ATK becomes the larger number rolled x 700 until your opponent's next End Phase, then if the total roll was exactly 7, apply 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send all other cards on the field to the Graveyard.", "Special Summon 1 monster from your hand or from either Graveyard.", "Draw 3 cards, then discard 2 cards." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 3 then
        kit.op(g, { op = "draw", n = 3, who = "me" })
        kit.op(g, { op = "discard", n = 2, filter = {} })
      end
    end,
  }
end)
