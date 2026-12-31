-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49905576, "Meltiel, Sage of the Sky", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a Counter Trap Card is activated, immediately after it resolves, gain 1000 LP, and if you do, if \"The Sanctuary in the Sky\" is on the field, destroy 1 card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
