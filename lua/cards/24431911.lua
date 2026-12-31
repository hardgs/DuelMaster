-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24431911, "Tellusion the Magna Warrior", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect (Quick Effect): You can target 1 monster your opponent controls; destroy it, or if you targeted an EARTH monster, you can take control of it instead.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
  c:quick{
    range = { "banished" },
    speed = 2,
    description = "During your opponent's turn (Quick Effect): You can Tribute this card; Special Summon 2 of your banished \"Magnet Warrior Sigma\" monsters.",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "magnet warrior sigma" }, race = "Warrior", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
