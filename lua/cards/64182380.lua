-- GENERATED from src/game/scripts/gen/64182380.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(64182380, "Garunix Eternity, Hyang of the Fire Kings", function(c)
  c:continuous{
    stat = { atk = 500 },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "2+ Level 8 monsters\r\nIf this card is Xyz Summoned: You can destroy all other monsters on the field. You can detach 1 material from this card, then target 1 Spell/Trap on the field; destroy it, and if you do, this card gains 500 ATK. If this card is destroyed while it has material: You can Special Summon \"Fire King\" monsters from your GY, up to the number of materials this card had. You can only use each effect of \"Garunix Eternity, Hyang of the Fire Kings\" once per turn.",
  }
end)
