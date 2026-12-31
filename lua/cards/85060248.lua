-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85060248, "Mind Protector", function(c)
  c:ignition{
    range = { "monster" },
    description = "If they cannot, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
