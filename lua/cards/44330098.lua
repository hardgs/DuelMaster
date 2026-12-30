-- GENERATED from src/game/scripts/gen/44330098.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(44330098, "Gorz the Emissary of Darkness", function(c)
  c:trigger{
    event = "damage_dealt",
    range = { "hand" },
    speed = 2,
    description = "When you take damage (and control no cards): Special Summon this card from your hand.",
    condition = function(g) return (((g.event.player == g.player) and (#g:cards({ player = g.player, location = { "monster", "spell", "field" } }) == 0)) and (g:freeMonsterZones(g.player) > 0)) end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
