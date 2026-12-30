-- GENERATED from src/game/scripts/gen/67169062.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(67169062, "Pot of Avarice", function(c)
  c:activate{
    description = "Target 5 monsters in your GY; shuffle them into the Deck, then draw 2 cards.",
    condition = function(g) return ((#g:grave(g.player).filter(function(h) return h.isMonster() end) >= 5) and g:canDraw(g.player, 2)) end,
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return h.isMonster() end)
      local ts = g:selectCards({ from = pool, min = 5, max = 5, title = "Choose 5 monsters to shuffle into the Deck" })
      if (#ts < 5) then
        return
      end
      g:toDeck(ts, { position = "shuffle" })
      g:draw(g.player, 2)
    end,
  }
end)
