-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12510878, "Neo-Parshath, the Sky Paladin", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by Tributing 1 \"Airknight Parshath\".",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "If this card inflicts battle damage to your opponent: Draw 1 card.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
