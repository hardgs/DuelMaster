-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55573346, "Oops!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 card you control; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
