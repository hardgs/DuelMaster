-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4178474, "Raigeki Break", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 card, then target 1 card on the field; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
