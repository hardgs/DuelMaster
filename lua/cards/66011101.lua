-- GENERATED from src/game/scripts/gen/66011101.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(66011101, "Number 60: Dugares the Timeless", function(c)
  c:ignition{
    description = "Detach 2 materials: draw 2 cards, then discard 1 card.",
    condition = function(g) return ((#(truthy((truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials))) and (truthy((truthy(g.card) and (g.card.raw))) and (g.card.raw.materials)) or ({  })) >= 2) and g:canDraw(g.player, 2)) end,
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
      g:draw(g.player, 2)
      local hs = g:selectCards({ from = g:hand(g.player), min = 1, max = 1, title = "Discard 1 card" })
      if truthy(#hs) then
        g:discard(hs[1], { reason = "effect" })
      end
    end,
  }
end)
