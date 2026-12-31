-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97489701, "Red Nova Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each Tuner monster in your Graveyard.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { kind = "monster", isTuner = true } }, g) end },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can target the attacking monster; banish this card, and if you do, negate that attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "banished" },
    description = "During the next End Phase: Special Summon this card banished by this effect.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
