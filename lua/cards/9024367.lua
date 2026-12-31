-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9024367, "Galaxy Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot attack directly, and can only attack Dragon-Type monsters.",
    props = { "cannot_attack" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles a Dragon-Type monster, this card gains 1000 ATK during the Damage Step only, also that monster has its effects negated during this Battle Phase, as long as this card remains face-up on the field.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
