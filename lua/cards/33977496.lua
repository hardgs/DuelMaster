-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33977496, "Thousand Needles", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this Defense Position card is attacked and if the DEF of this card is higher than the ATK of the attacking monster, destroy the attacking monster at the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
