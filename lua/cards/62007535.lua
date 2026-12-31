-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62007535, "Steelswarm Longhorn", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card was Tribute Summoned by Tributing a \"Steelswarm\" monster(s): You can pay 1000 Life Points to target 1 monster on the field; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
