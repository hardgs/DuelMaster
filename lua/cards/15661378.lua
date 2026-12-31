-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15661378, "Trishula, the Dragon of Icy Imprisonment", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card was Special Summoned using only monsters that were originally Dragons: You can reveal and banish 3 cards (1 from your Deck, 1 from the top of your opponent's Deck, and 1 from their Extra Deck).",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 3, max = 3 } } })
    end,
  }
end)
