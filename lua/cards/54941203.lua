-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54941203, "Tuning Magician", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have 2 \"Magician\" cards in your Pendulum Zones, while this card is in your hand or Graveyard: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return (g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[1] ~= nil and g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[2] ~= nil) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: Your opponent gains 400 LP, then you take 400 damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "me" })
    end,
  }
end)
