-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54497620, "Gadget Driver", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send this card from your hand to the Graveyard and select any number of face-up \"Morphtronic\" monsters you control.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
