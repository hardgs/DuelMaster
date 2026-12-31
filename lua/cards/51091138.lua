-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51091138, "Fuse Line", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While this card is Set: Target 1 card on the field in this card's column; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
