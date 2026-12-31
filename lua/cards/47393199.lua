-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47393199, "Guardragon Cataclysm", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Dragon monster, then target 2 cards on the field; destroy them.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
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
