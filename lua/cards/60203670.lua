-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60203670, "Gold Pride - Eliminator", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your LP are lower than your opponent's: You can Special Summon this card from your hand.",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 other \"Gold Pride\" monster from your hand, face-up field, or GY; Special Summon 1 \"Gold Pride Token\" (Machine/DARK/ATK 0/DEF 0) with the same Level as that banished monster, also this card cannot be used as material for a Fusion, Synchro, Xyz, or Link Summon this turn, except for a ",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Gold Pride", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
end)
