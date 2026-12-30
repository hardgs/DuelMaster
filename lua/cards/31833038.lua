-- GENERATED from src/game/scripts/gen/31833038.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(31833038, "Borreload Dragon", function(c)
  c:continuous{
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "Neither player can target this card with monster effects.",
  }
end)
