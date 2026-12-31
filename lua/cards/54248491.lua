-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54248491, "Relinquished Spider", function(c)
  c:ignition{
    range = { "grave" },
    description = "If you have 4 or more Insect-Type monsters in your Graveyard, you can Tribute this card to destroy all face-up Defense Position monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
