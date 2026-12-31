-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44155002, "The Fabled Unicore", function(c)
  c:ignition{
    range = { "monster" },
    description = "While you and your opponent have the same number of cards in hand, negate all cards and effects activated by your opponent, and if you do, destroy those cards.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
