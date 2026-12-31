-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20419926, "Execute Protocols", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During each Battle Phase: You can banish 1 DARK Link Monster from your GY, then target 1 \"Borrel\" monster you control; until the end of this turn, it gains ATK equal to the ATK of the monster banished to activate this effect.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { attribute = "DARK", kind = "monster", isLink = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "borrel" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "target", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" } }, key = "atk", dur = "permanent" })
    end,
  }
end)
