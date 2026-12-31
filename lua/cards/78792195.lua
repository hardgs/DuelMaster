-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78792195, "Hand of the Six Samurai", function(c)
  c:ignition{
    range = { "monster" },
    description = "If you control another \"Six Samurai\" monster: You can Tribute 1 \"Six Samurai\" monster, then target 1 monster on the field; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "six samurai" }, kind = "monster" } }) == false then return false end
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
