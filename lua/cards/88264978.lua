-- GENERATED from src/game/scripts/gen/88264978.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(88264978, "Red-Eyes Darkness Metal Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by banishing 1 face-up Dragon monster you control. You can only Special Summon \"Red-Eyes Darkness Metal Dragon\" once per turn this way. During your Main Phase: You can Special Summon 1 Dragon monster from your hand or GY, except \"Red-Eyes Darkness Metal Dragon\". You can only use this effect of \"Red-Eyes Darkness Metal Dragon\" once per turn.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and g:monsters(g.player).some(function(h) return (not truthy(h.raw.faceDown) and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end)) end,
    cost = function(g)
      local pool = g:monsters(g.player).filter(function(h) return ((not truthy(h.raw.faceDown) and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) and (h.uid ~= g.card.uid)) end)
      if not truthy(#pool) then
        return false
      end
      g:banish(pool[1], { reason = "cost" })
    end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
