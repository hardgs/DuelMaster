-- GENERATED from src/game/scripts/gen/24361622.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(24361622, "Hieratic Seal of the Heavenly Spheres", function(c)
  c:ignition{
    description = "Tribute 1 monster: Special Summon 1 Dragon monster from your hand or Deck in Defense Position.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and (g:hand(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end) or g:deck(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end))) end,
    limit = { count = 1 },
    cost = function(g)
      local pool = aconcat(g:hand(g.player).filter(function(h) return h.isMonster() end), g:monsters(g.player))
      if not truthy(#pool) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Tribute 1 monster" })
      if not truthy(#ts) then
        return false
      end
      g:sendToGrave(ts[1], { reason = "tribute" })
    end,
    operation = function(g)
      local pool = aconcat(g:hand(g.player), g:deck(g.player)).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 Dragon" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "defense" })
      end
    end,
  }
end)
