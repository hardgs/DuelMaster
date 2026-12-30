-- GENERATED from src/game/scripts/gen/21887175.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(21887175, "Mekk-Knight Crusadia Avramax", function(c)
  c:continuous{
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "Your opponent cannot target this card with card effects.",
  }
end)
