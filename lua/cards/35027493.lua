-- GENERATED from src/game/scripts/gen/35027493.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(35027493, "Deck Devastation Virus", function(c)
  c:activate{
    speed = 2,
    description = "Tribute 1 DARK monster with 2000+ ATK: your opponent sends all monsters with 2000+ ATK from their hand to the GY, then sends the top 3 cards of their Deck to the GY.",
    condition = function(g) return g:monsters(g.player).some(function(h) return ((tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "dark") and (h.atk >= 2000)) end) end,
    cost = function(g)
      local pool = g:monsters(g.player).filter(function(h) return ((tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "dark") and (h.atk >= 2000)) end)
      if not truthy(#pool) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Tribute 1 DARK monster (2000+ ATK)" })
      if not truthy(#ts) then
        return false
      end
      g:sendToGrave(ts[1], { reason = "tribute" })
    end,
    operation = function(g)
      local hand = g:hand(g:opponentOf(g.player)).filter(function(h) return (h.isMonster() and (tonumber((truthy(h.baseAtk) and h.baseAtk or (0))) >= 2000)) end)
      if truthy(#hand) then
        g:discard(hand)
      end
      g:mill(g:opponentOf(g.player), 3)
    end,
  }
end)
