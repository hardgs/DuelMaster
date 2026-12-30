-- GENERATED from src/game/scripts/gen/74371660.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(74371660, "Mermail Abyssgaios", function(c)
  c:continuous{
    props = { "cannot_attack" },
    appliesTo = function(g, t) return ((g:monsters(g:opponentOf(g.player)).some(function(h) return (h.uid == t.uid) end) and (tonumber((truthy(t.level) and t.level or (0))) >= 5)) and (#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) > 0)) end,
    description = "While this card has material: Level 5+ opponent monsters cannot attack.",
  }
end)
