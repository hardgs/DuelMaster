-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39168895, "Berserk Gorilla", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is in face-up Defense Position, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
