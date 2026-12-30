-- GENERATED from src/game/scripts/gen/56700100.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(56700100, "My Friend Purrely", function(c)
  c:activate{
    description = "Pay 500 LP: add 1 \"purrely\" card from your Deck to your hand (reveal-3 approximation).",
    condition = function(g) return ((g:lp(g.player) > 500) and g:deck(g.player).some(function(h) return h.name.toLowerCase().includes("purrely") end)) end,
    cost = function(g)
      g:damage(g.player, 500, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return h.name.toLowerCase().includes("purrely") end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 card to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
