-- GENERATED from src/game/scripts/gen/84013237.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(84013237, "Number 39: Utopia", function(c)
  c:trigger{
    event = "attack_declared",
    speed = 2,
    description = "When a monster declares an attack: detach 1 material; negate the attack.",
    condition = function(g) return (truthy(((#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) >= 1) and g.eventCard)) and ((g.eventCard.controller ~= g.player))) end,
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
      g:negateAttack()
    end,
  }
end)
