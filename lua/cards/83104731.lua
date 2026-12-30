-- GENERATED from src/game/scripts/gen/83104731.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(83104731, "Ancient Gear Golem", function(c)
  c:continuous{
    props = { "piercing" },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
  }
end)
