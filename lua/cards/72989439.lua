-- GENERATED from src/game/scripts/gen/72989439.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(72989439, "Black Luster Soldier - Envoy of the Beginning", function(c)
  c:ignition{
    range = { "hand" },
    description = "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) by banishing 1 LIGHT and 1 DARK monster from your GY. Once per turn, you can activate 1 of these effects.\r",
    condition = function(g) return (g:freeMonsterZones(g.player) > 0) end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
