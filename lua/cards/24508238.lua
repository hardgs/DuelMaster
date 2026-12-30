-- GENERATED from src/game/scripts/gen/24508238.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(24508238, "D.D. Crow", function(c)
  c:quick{
    range = { "hand" },
    description = "(Quick Effect): You can discard this card to the GY, then target 1 card in your opponent's GY; banish that target.",
    condition = function(g) return (#g:grave(g:opponentOf(g.player)) > 0) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local gs = g:grave(g:opponentOf(g.player))
      if not truthy(#gs) then
        return
      end
      local ts = g:selectCards({ from = gs, min = 1, max = 1, title = "Banish 1 card from your opponent's GY" })
      if truthy(#ts) then
        g:banish(ts[1])
      end
    end,
  }
end)
