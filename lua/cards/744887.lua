-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(744887, "Utgarda, Generaider Boss of Delusion", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 2 \"Generaider\" monsters and/or Rock monsters, then target 1 card on the field; banish it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { names = { "generaider" }, race = "Rock", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
