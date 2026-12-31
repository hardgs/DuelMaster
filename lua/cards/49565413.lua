-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49565413, "Chaos Beast", function(c)
  c:continuous{
    range = { "monster" },
    description = "If any card(s) have been banished this turn, this card gains 1000 ATK.",
    stat = { atk = 1000 },
  }
  c:ignition{
    range = { "banished" },
    description = "You can target 1 of your banished LIGHT or DARK monsters; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase, except the turn this card was sent to the GY: You can banish 1 LIGHT and 1 DARK monster from your hand and/or GY, except this card; Special Summon this card from your GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
