-- GENERATED from src/game/scripts/gen/102380.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(102380, "Lava Golem", function(c)
  c:ignition{
    range = { "hand" },
    description = "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) to your opponent's field by Tributing 2 monsters they control. You cannot Normal Summon/Set the turn you Special Summon this card. Once per turn, during your Standby Phase: Take 1000 damage.",
    condition = function(g) return ((g:freeMonsterZones(g:opponentOf(g.player)) > 0) and (#g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end) >= 2)) end,
    cost = function(g)
      local pool = g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end)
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
      g:specialSummon(g.card, { player = g:opponentOf(g.player), position = "attack" })
    end,
  }
end)
