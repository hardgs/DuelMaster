-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81171949, "Jackpot 7", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: Shuffle this card from the field into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card in your possession is sent to your Graveyard by an opponent's card effect: Banish this card. If 3 of your \"Jackpot 7\" are currently banished, and were all banished by this effect, you win the Duel.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
