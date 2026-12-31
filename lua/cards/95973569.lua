-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95973569, "T.G. Glaive Blaster", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can target 1 monster on the field Special Summoned from the Extra Deck; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "extra", "deck" }, who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster(s) is banished face-up (except during the Damage Step): You can target 1 of them; Special Summon it to your field, ignoring its Summoning conditions.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
