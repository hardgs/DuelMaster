-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96704974, "Boogie Trap", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 2 cards, then target 1 Trap in your GY; Set that target. It can be activated this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 2, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "trap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
