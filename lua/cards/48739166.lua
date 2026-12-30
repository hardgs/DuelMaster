-- GENERATED from src/game/scripts/gen/48739166.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(48739166, "Number 101: Silent Honor ARK", function(c)
  c:ignition{
    description = "Detach 2 material(s): target 1 Special Summoned opponent monster in Attack Position; attach it to this card as material.",
    condition = function(g) return ((#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) >= 2) and (#g:monsters(g:opponentOf(g.player)).filter(function(h) return (h.inAttackPosition() and (h.raw.summonedTurn ~= nil)) end) > 0)) end,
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
      local pool = g:monsters(g:opponentOf(g.player)).filter(function(h) return h.inAttackPosition() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Attach 1 opponent monster as material" })
      if not truthy(#ts) then
        return
      end
      g:sendToGrave(ts[1])
      g.card.raw.materials = aconcat((truthy(g.card.raw.materials) and g.card.raw.materials or ({  })), { ts[1].raw.instanceId })
      g:log((ts[1].name .. " was attached as material."))
    end,
  }
end)
