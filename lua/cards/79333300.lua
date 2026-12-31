-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79333300, "Spiritual Wind Art - Miyabi", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 WIND monster, then target 1 card your opponent controls; place that card on the bottom of the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "WIND", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
