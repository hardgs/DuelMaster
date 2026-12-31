-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74131780, "Exiled Force", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card to target 1 monster on the field; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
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
