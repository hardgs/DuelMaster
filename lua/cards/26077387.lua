-- GENERATED from src/game/scripts/gen/26077387.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(26077387, "Sky Striker Ace - Raye", function(c)
  c:quick{
    description = "Tribute this card: Special Summon 1 \"Sky Striker Ace\" monster from your Extra Deck.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and g:extraDeck(g.player).some(function(h) return h.name.toLowerCase().includes("sky striker ace") end)) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "tribute" })
    end,
    operation = function(g)
      local pool = g:extraDeck(g.player).filter(function(h) return h.name.toLowerCase().includes("sky striker ace") end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 Sky Striker Ace" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
end)
