-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26593852, "Ally of Justice Catastor", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card battles a face-up non-DARK monster: Destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
