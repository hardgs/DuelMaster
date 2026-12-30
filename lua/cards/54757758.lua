-- GENERATED from src/game/scripts/gen/54757758.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(54757758, "Mudragon of the Swamp", function(c)
  c:continuous{
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "Your opponent cannot target this card with card effects.",
  }
end)
