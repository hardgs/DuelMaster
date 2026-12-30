-- GENERATED from src/game/scripts/gen/1546123.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(1546123, "Cyber End Dragon", function(c)
  c:continuous{
    props = { "piercing" },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
  }
end)
