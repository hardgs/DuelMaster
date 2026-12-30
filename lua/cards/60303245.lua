-- GENERATED from src/game/scripts/gen/60303245.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(60303245, "Salamangreat Almiraj", function(c)
  c:quick{
    description = "Tribute this card: 1 monster you control cannot be destroyed by your opponent's card effects this turn.",
    condition = function(g) return (#g:monsters(g.player).filter(function(h) return (h.uid ~= g.card.uid) end) > 0) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "tribute" })
    end,
    operation = function(g)
      local pool = g:monsters(g.player)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Protect 1 monster" })
      if truthy(#ts) then
        g:addProp(ts[1], "indestructible_effect", { duration = "end_turn" })
      end
    end,
  }
end)
