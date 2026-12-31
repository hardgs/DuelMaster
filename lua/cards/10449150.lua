-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10449150, "Shuttleroid", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card is targeted for an attack: You can banish this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "banished" },
    description = "During your next Standby Phase: Special Summon this card banished by this effect.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
