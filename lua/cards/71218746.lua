-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71218746, "Drillroid", function(c)
  c:ignition{
    range = { "monster" },
    description = "Before damage calculation, if this card attacks a Defense Position monster: Destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
