-- GENERATED from src/game/scripts/gen/35261759.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(35261759, "Pot of Desires", function(c)
  c:activate{
    description = "Banish 10 cards from the top of your Deck, face-down; draw 2 cards.",
    condition = function(g) return ((g:deckCount(g.player) >= 10) and g:canDraw(g.player, 2)) end,
    operation = function(g)
      g:banish(g:deckTop(g.player, 10), { faceDown = true })
      g:draw(g.player, 2)
    end,
  }
end)
