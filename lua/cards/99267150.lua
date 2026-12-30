-- GENERATED from src/game/scripts/gen/99267150.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(99267150, "Five-Headed Dragon", function(c)
  c:continuous{
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "5 Dragon monsters\r\nMust be Fusion Summoned. Cannot be destroyed by battle with a DARK, EARTH, WATER, FIRE, or WIND monster.",
  }
end)
