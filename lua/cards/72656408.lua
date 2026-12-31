-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72656408, "Bystial Baldrake", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 LIGHT or DARK monster in either GY; banish it, and if you do, Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Special Summons a Ritual, Fusion, Synchro, Xyz, and/or Link Monster(s) (except during the Damage Step): You can Tribute 1 other LIGHT or DARK monster, then target 1 of those Special Summoned monsters; banish it.",
    condition = function(g) return (g.event.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
