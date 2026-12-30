-- GENERATED from src/game/scripts/gen/53714009.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(53714009, "Flamvell Uruquizas", function(c)
  c:continuous{
    stat = { atk = 300 },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "1 Tuner + 1 or more non-Tuner monsters\nDuring battle between this attacking card and a Defense Position monster whose DEF is lower than the ATK of this card, inflict the difference as Battle Damage to your opponent. This card gains 300 ATK each time it inflicts Battle Damage to your opponent.",
  }
end)
