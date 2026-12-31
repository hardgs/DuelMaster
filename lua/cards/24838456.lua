-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24838456, "Vanity's Call", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only as Chain Link 4 or higher. Pay half your Life Points. Negate the activation and effects of all other cards in the same Chain, and destroy them.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
