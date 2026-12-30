-- GENERATED from src/game/scripts/gen/90673288.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(90673288, "Sky Striker Ace - Shizuku", function(c)
  c:continuous{
    stat = { atk = function(g) return ((-100) * #g:grave(g.player).filter(function(h) return h.isSpell() end)) end, def = function(g) return ((-100) * #g:grave(g.player).filter(function(h) return h.isSpell() end)) end },
    appliesTo = function(g, t) return g:monsters(g:opponentOf(g.player)).some(function(h) return (h.uid == t.uid) end) end,
    description = "Opponent monsters lose 100 ATK/DEF for each Spell in your GY.",
  }
end)
