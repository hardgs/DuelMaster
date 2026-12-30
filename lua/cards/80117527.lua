-- GENERATED from src/game/scripts/gen/80117527.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(80117527, "Number 11: Big Eye", function(c)
  c:ignition{
    description = "Detach 1 material(s): target 1 opponent monster; it cannot attack or change its battle position until the end of the turn (control-change approximation).",
    condition = function(g) return ((#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) >= 1) and (#g:monsters(g:opponentOf(g.player)) > 0)) end,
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
      local pool = g:monsters(g:opponentOf(g.player))
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Target 1 opponent monster" })
      if truthy(#ts) then
        g:addProp(ts[1], "cannot_attack", { duration = "end_turn" })
        g:addProp(ts[1], "cannot_change_position", { duration = "end_turn" })
        g:log("Control change is approximated: the monster cannot attack or change position this turn.")
      end
    end,
  }
end)
