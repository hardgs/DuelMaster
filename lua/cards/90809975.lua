-- GENERATED from src/game/scripts/gen/90809975.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(90809975, "Toadally Awesome", function(c)
  c:ignition{
    description = "Detach 1 material (during your Standby Phase approximation): Special Summon 1 matching monster from your Deck.",
    condition = function(g) return ((#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) >= 1) and (g:freeMonsterZones(g.player) > 0)) end,
    limit = { count = 1 },
    operation = function(g)
      local mats = (truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })).map(function(id) return g:find(id) end).filter(function(el_1) return truthy(el_1) end)
      if (#mats < 1) then
        return
      end
      for i = 1, 1 do
        local mat = mats[i]
        if not truthy(mat) then
          break
        end
        g.card.raw.materials = (truthy(g.card.raw.materials) and g.card.raw.materials or ({  })).filter(function(id) return (id ~= mat.raw.instanceId) end)
        g:sendToGrave(mat)
      end
      local pool = g:deck(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "aqua")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your Deck" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "defense" })
      end
    end,
  }
end)
