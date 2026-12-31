-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45023678, "Lightning Punisher", function(c)
  c:ignition{
    range = { "monster" },
    description = "After a Chain with 3 or more Links resolves, destroy 1 card on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
