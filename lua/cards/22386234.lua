-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22386234, "Aurora Paragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "When another monster is Normal Summoned to either player's side of the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
