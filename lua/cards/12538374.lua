-- GENERATED from src/game/scripts/gen/12538374.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(12538374, "Treeborn Frog", function(c)
  c:trigger{
    event = "phase_start",
    range = { "grave" },
    description = "Once per turn, during your Standby Phase (if you control no monsters): Special Summon this card from your GY.",
    condition = function(g) return (((((g.event.phase == "standby") and (g.event.player == g.player)) and (g.card.location == "grave")) and (#g:monsters(g.player) == 0)) and (g:freeMonsterZones(g.player) > 0)) end,
    limit = { count = 1 },
    operation = function(g)
      g:specialSummon(g.card, { position = "attack" })
    end,
  }
end)
