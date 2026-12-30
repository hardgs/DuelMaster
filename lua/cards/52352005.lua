-- GENERATED from src/game/scripts/gen/52352005.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(52352005, "XX-Saber Gottoms", function(c)
  c:ignition{
    description = "Tribute 1 \"x-saber\" monster: discard 1 random card from your opponent's hand.",
    condition = function(g) return (g:monsters(g.player).some(function(h) return (h.name.toLowerCase().includes("x-saber") and (h.uid ~= g.card.uid)) end) and (#g:hand(g:opponentOf(g.player)) > 0)) end,
    limit = { count = 1 },
    cost = function(g)
      local pool = g:monsters(g.player).filter(function(h) return (h.name.toLowerCase().includes("x-saber") and (h.uid ~= g.card.uid)) end)
      if not truthy(#pool) then
        return false
      end
      g:sendToGrave(pool[1], { reason = "tribute" })
    end,
    operation = function(g)
      local hand = g:hand(g:opponentOf(g.player))
      if truthy(#hand) then
        g:discard(hand[(g:random(#hand)) + 1], { reason = "effect" })
      end
    end,
  }
end)
