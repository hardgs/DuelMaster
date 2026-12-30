-- GENERATED from src/game/scripts/gen/82633039.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(82633039, "Castel, the Skyblaster Musketeer", function(c)
  c:ignition{
    description = "Detach 2 material(s): target 1 card on the field; shuffle it into the Deck.",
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
      local pool = g:cards({ player = "both", location = { "monster", "spell", "field" } }).filter(function(h) return (h.uid ~= g.card.uid) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Shuffle 1 card into the Deck" })
      if truthy(#ts) then
        g:toDeck(ts, { position = "shuffle" })
      end
    end,
  }
end)
