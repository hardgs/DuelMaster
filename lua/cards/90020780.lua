-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90020780, "Shinobi Necro", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If another Zombie monster is Special Summoned from your GY while you control this monster (except during the Damage Step): You can draw 1 card, then discard 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in the GY is banished face-up to activate an effect, or by an effect: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
