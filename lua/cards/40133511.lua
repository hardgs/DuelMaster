-- GENERATED from src/game/scripts/gen/40133511.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(40133511, "Bazoo the Soul-Eater", function(c)
  c:continuous{
    stat = { atk = 300 },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "Once per turn: You can banish up to 3 monsters from your Graveyard; this card gains 300 ATK for each, until the end of your opponent's turn.",
  }
end)
