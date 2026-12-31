-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27174286, "Return from the Different Dimension", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay half your Life Points; Special Summon as many of your banished monsters as possible.",
    cost = function(g)
      if kit.pay(g, { op = "payLpHalf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase, banish all monsters that were Special Summoned by this effect.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
