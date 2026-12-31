-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52265835, "Ally of Justice Rudra", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles a LIGHT monster, it gains 700 ATK during the Damage Step only.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
