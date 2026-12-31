-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80584548, "Ballista Squad", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 monster, then target 1 card your opponent controls; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
