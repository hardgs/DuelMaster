-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83228073, "Two Thousand Needles", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this Defense Position card is attacked and the ATK of the attacking monster is lower than the DEF of this card, destroy the attacking monster at the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
