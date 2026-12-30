-- GENERATED from src/game/scripts/gen/86148577.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(86148577, "Guardragon Elpy", function(c)
  c:ignition{
    description = "Once per duel: Special Summon 1 Dragon monster from your Extra Deck in Defense Position.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and g:extraDeck(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end)) end,
    limit = { count = 1, per = "duel" },
    operation = function(g)
      local pool = aconcat(g:extraDeck(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end), g:hand(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end), g:deck(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end))
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 Dragon" })
      if truthy(#ts) then
        if (ts[1].location == "deck") then
          g:shuffle(g.player)
        end
        g:specialSummon(ts[1], { position = "defense" })
      end
    end,
  }
end)
