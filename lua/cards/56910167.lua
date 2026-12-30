-- GENERATED from src/game/scripts/gen/56910167.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(56910167, "Superdreadnought Rail Cannon Gustav Max", function(c)
  c:ignition{
    description = "Detach 1 material: inflict 2000 damage to your opponent.",
    condition = function(g) return (#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) >= 1) end,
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
      g:damage(g:opponentOf(g.player), 2000)
    end,
  }
end)
