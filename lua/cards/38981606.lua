-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38981606, "Desert Protector", function(c)
  c:ignition{
    range = { "monster" },
    description = "If an Insect-Type monster you control would be destroyed, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
