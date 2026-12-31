-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87523462, "Winged Sage Falcos", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's face-up Attack Position monster by battle and sends it to their Graveyard: You can place that monster on top of their Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
