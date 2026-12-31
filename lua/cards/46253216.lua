-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46253216, "Bad Aim", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent's card or effect is activated: Target 1 card on the field (other than that card); destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
