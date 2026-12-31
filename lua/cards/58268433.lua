-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58268433, "Blade Rabbit", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is changed from Attack Position to face-up Defense Position, destroy 1 monster on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
