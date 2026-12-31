-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32539892, "Minar", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card is discarded directly from your hand to the Graveyard by an effect of a card controlled by your opponent, inflict 1000 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
