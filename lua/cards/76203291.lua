-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76203291, "Golden Flying Fish", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 other Fish-Type monster, then target 1 card on the field; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Fish", kind = "monster" } }) == false then return false end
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
