-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57543573, "Worm Illidan", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can remove 2 Worm Counters from this card to select 1 card your opponent controls, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Worm", n = 2, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
