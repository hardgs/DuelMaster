-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95214051, "Jade Insect Whistle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent selects 1 Insect-Type Monster from their Deck. After shuffling the Deck, place the card on top of the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
