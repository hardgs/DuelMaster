-- GENERATED from src/game/scripts/gen/98645731.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(98645731, "Pot of Duality", function(c)
  c:activate{
    description = "Excavate the top 3 cards of your Deck, add 1 of them to your hand, shuffle the rest back.",
    condition = function(g) return (g:deckCount(g.player) >= 3) end,
    operation = function(g)
      local top = g:deckTop(g.player, 3)
      g:reveal(top)
      local ts = g:selectCards({ from = top, min = 1, max = 1, title = "Add 1 excavated card to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
      g:toDeck(top, { position = "shuffle" })
    end,
  }
end)
