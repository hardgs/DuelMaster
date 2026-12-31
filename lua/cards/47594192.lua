-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47594192, "Three of a Kind", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control 3 or more monsters with the same name, except Tokens: Target 3 cards your opponent controls; destroy those targets.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
