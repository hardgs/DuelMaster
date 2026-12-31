-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26511269, "Penalty Game \"GREED, the Illusion of Avarice\"", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent added a card(s) from the Deck to the hand this turn, except during the Draw Phase: Inflict 400 damage to your opponent for each card in their hand, then if the total number of cards in their hand, field, and GY is 20 or more, you can banish their entire hand.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
