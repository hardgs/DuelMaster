-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86926989, "Shiranui Skillsaga Supremacy", function(c)
  c:continuous{
    range = { "monster" },
    description = "Synchro Monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isSynchro = true }, t, g) end,
  }
  c:continuous{
    range = { "monster" },
    description = "FIRE monsters you control cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "FIRE", kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn (Quick Effect): You can target 1 of your banished Zombie Synchro Monsters; Special Summon it to your zone this card points to.",
    condition = function(g) return (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { race = "Zombie", kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
