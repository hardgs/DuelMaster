-- GENERATED from src/game/scripts/gen/62015408.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(62015408, "Ghost Reaper & Winter Cherries", function(c)
  c:quick{
    range = { "hand" },
    description = "If your opponent controls more monsters than you do (Quick Effect): You can discard this card; reveal 1 card in your Extra Deck, then look at your opponent's Extra Deck, also banish all cards in their Extra Deck with the same name as that revealed card. You can only use this effect of \"Ghost Reaper & Winter Cherries\" once per turn.",
    condition = function(g) return ((#g:extraDeck(g:opponentOf(g.player)) > 0) and (#g:extraDeck(g.player) > 0)) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local ex = g:extraDeck(g.player)
      local ts = g:selectCards({ from = ex, min = 1, max = 1, title = "Reveal 1 card in your Extra Deck" })
      if not truthy(#ts) then
        return
      end
      g:reveal(ts)
      local dup = g:extraDeck(g:opponentOf(g.player)).filter(function(h) return (h.id == ts[1].id) end)
      if truthy(#dup) then
        g:banish(dup, { faceDown = false })
        g:log((("Banished all copies of " .. ts[1].name) .. " from the opponent's Extra Deck."))
      end
    end,
  }
end)
