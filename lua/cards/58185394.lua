-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58185394, "Giant Kozaky", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there is no face-up \"Kozaky\" on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
