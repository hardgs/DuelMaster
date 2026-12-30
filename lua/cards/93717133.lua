-- GENERATED from src/game/scripts/gen/93717133.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(93717133, "Galaxy-Eyes Photon Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by Tributing 2 monsters with 2000 or more ATK. During the Battle Step, if this card battles an opponent's monster (Quick Effect): You can target that opponent's monster; banish both this card from the field and that target. Return those banished monsters to the field at the end of the Battle Phase, and if you banished an Xyz Monster, this card gains 500 ATK for each material it had when it was banished.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and (#g:monsters(g.player).filter(function(h) return (not truthy(h.raw.faceDown) and (h.atk >= 2000)) end) >= 2)) end,
    cost = function(g)
      local pool = g:monsters(g.player).filter(function(h) return (not truthy(h.raw.faceDown) and (h.atk >= 2000)) end)
      if (#pool < 2) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 2, max = 2, title = "Tribute 2 monster(s)" })
      if (#ts < 2) then
        return false
      end
      for _, t in ipairs(ts) do
        g:sendToGrave(t, { reason = "tribute" })
      end
    end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
