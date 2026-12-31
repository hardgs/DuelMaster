-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9848939, "Woodland Archer", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card to add 1 Gemini monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
