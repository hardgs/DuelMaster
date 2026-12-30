-- GENERATED from src/game/scripts/gen/65192027.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(65192027, "Dark Armed Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by having exactly 3 DARK monsters in your GY. You can banish 1 DARK monster from your GY, then target 1 card on the field; destroy that target.",
    condition = function(g) return (g:freeMonsterZones(g.player) > 0) end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
