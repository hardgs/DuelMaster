-- GENERATED from src/game/scripts/gen/90448279.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(90448279, "Divine Arsenal AA-ZEUS - Sky Thunder", function(c)
  c:ignition{
    description = "Detach 2 materials: send all other cards from the field to the GY.",
    condition = function(g) return (#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) >= 2) end,
    limit = { count = 1 },
    operation = function(g)
      local mats = (truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })).map(function(id) return g:find(id) end).filter(function(el_1) return truthy(el_1) end)
      if (#mats < 2) then
        return
      end
      for i = 1, 2 do
        local mat = mats[i]
        if not truthy(mat) then
          break
        end
        g.card.raw.materials = (truthy(g.card.raw.materials) and g.card.raw.materials or ({  })).filter(function(id) return (id ~= mat.raw.instanceId) end)
        g:sendToGrave(mat)
      end
      g:sendToGrave(g:cards({ player = "both", location = { "monster", "spell", "field" } }).filter(function(h) return (h.uid ~= g.card.uid) end))
    end,
  }
end)
