-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7180418, "Armor Exe", function(c)
  c:ignition{
    range = { "monster" },
    description = "If you do not, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
