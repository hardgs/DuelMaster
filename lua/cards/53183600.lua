-- GENERATED from src/game/scripts/gen/53183600.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(53183600, "Blue-Eyes Toon Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) by Tributing 2 monsters, while you control \"Toon World\". Cannot attack the turn it is Special Summoned. You must pay 500 LP to declare an attack with this monster. If \"Toon World\" on the field is destroyed, destroy this card. Can attack your opponent directly, unless they control a Toon monster, in which case this card must target a Toon monster for its attacks.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and (#g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end) >= 2)) end,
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
      g:specialSummon(g.card)
    end,
  }
end)
