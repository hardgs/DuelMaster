-- GENERATED from src/game/scripts/gen/84211599.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(84211599, "Pot of Prosperity", function(c)
  c:activate{
    description = "Banish 6 cards from your Extra Deck, face-down; excavate the top 6 cards of your Deck, add 1 to your hand, shuffle the rest back.",
    condition = function(g) return ((#g:extraDeck(g.player) >= 6) and (g:deckCount(g.player) >= 6)) end,
    operation = function(g)
      local ex = aconcat(g:extraDeck(g.player))
      local take = {  }
      local i = 0
      while truthy(((i < 6) and #ex)) do
        take.push(ex.splice(g:random(#ex), 1)[1])
        i = i + 1
      end
      g:banish(take, { faceDown = true })
      local top = g:deckTop(g.player, 6)
      g:reveal(top)
      local ts = g:selectCards({ from = top, min = 1, max = 1, title = "Add 1 excavated card to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
      g:toDeck(top, { position = "shuffle" })
    end,
  }
end)
