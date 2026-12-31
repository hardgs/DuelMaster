-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93014827, "Zero-Day Blaster", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 DARK Link Monster, then target cards on the field equal to its Link Rating; destroy them.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "DARK", kind = "monster", isLink = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
