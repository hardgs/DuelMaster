-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89211486, "Genex Doctor", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 face-up \"Genex Controller\" to select and destroy 1 card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
