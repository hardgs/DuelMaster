-- GENERATED from src/game/scripts/gen/69610924.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(69610924, "Number 17: Leviathan Dragon", function(c)
  c:continuous{
    stat = { atk = 500 },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "2 Level 3 monsters\nOnce per turn: You can detach 1 Xyz Material from this card; this card gains 500 ATK. If this card has no Xyz Material, it cannot attack your opponent directly.",
  }
end)
