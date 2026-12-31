-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58873391, "Fish Depth Charge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Fish-Type monster to target 1 card on the field; destroy that target, and if you do, draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Fish", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
