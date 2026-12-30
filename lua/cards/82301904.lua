-- GENERATED from src/game/scripts/gen/82301904.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(82301904, "Chaos Emperor Dragon - Envoy of the End", function(c)
  c:ignition{
    range = { "hand" },
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by banishing 1 LIGHT and 1 DARK monster from your GY. Once per turn: You can pay 1000 LP; send as many cards in both players' hands and on the field as possible to the GY, then inflict 300 damage to your opponent for each card sent to the opponent's GY by this effect. You cannot activate other cards or effects during the turn you activate this card's effect.",
    condition = function(g) return (g:freeMonsterZones(g.player) > 0) end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
