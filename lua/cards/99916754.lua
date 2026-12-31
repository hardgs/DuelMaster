-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99916754, "Naturia Exterio", function(c)
  c:ignition{
    range = { "grave" },
    description = "While this card is face-up on the field, you can negate the activation of a Spell/Trap Card, and destroy it, by removing from play 1 card from your Graveyard, then sending the top card of your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
