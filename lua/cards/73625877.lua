-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73625877, "Time Escaper", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can discard this card, then target 1 Psychic-Type monster you control; banish it until your next Standby Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Psychic", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
