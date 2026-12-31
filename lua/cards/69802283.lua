-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69802283, "Gathering Light", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish 1 monster you control, and 1 Synchro Monster in your GY that is a \"Power Tool\" monster or Level 7 or 8 Dragon monster, then target 1 card your opponent controls; destroy it. Level 7 or higher Synchro Monsters you control gain 400 ATK for each of your banished Level 7 or higher Synchro",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", levelMin = 7, isSynchro = true }, n = { min = 1, max = 1 } }, atk = 400, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack while you have a banished Synchro Monster: You can negate the attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
