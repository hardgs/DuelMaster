-- GENERATED from src/game/scripts/gen/82385847.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(82385847, "Dinowrestler Pankratops", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls more monsters than you do, you can Special Summon this card (from your hand). You can only Special Summon \"Dinowrestler Pankratops\" once per turn this way. (Quick Effect): You can Tribute 1 \"Dinowrestler\" monster, then target 1 card your opponent controls; destroy it. You can only use this effect of \"Dinowrestler Pankratops\" once per turn.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and (#g:monsters(g:opponentOf(g.player)) > #g:monsters(g.player))) end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
