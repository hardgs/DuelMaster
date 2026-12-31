-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88032368, "Second Booster", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card to select 1 face-up Attack Position monster you control.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
