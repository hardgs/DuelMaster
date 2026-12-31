-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83866861, "Frightfur Chimera", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card battles, your opponent cannot activate cards or effects until the end of the Damage Step.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can Special Summon that monster to your field, but its ATK is halved.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each monster you control that is owned by your opponent.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, g) end },
  }
end)
