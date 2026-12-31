-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2362787, "Light of Redemption", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 800 Life Points, then target 1 of your banished LIGHT monsters; add that target to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 800 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
