-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43889633, "Forgotten Temple of the Deep", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Level 4 or lower Fish, Sea Serpent or Aqua-Type monster you control; banish that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Sea Serpent", kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase: Special Summon the monster(s) banished by this effect.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
