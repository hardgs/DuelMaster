-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80485722, "Vampire Hunter", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card battles a DARK monster: Destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
