-- GENERATED from src/game/scripts/gen/81439173.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(81439173, "Foolish Burial", function(c)
  c:activate{
    description = "Send 1 monster from your Deck to the GY.",
    condition = function(g) return g:deck(g.player).some(function(h) return h.isMonster() end) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return h.isMonster() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Send 1 monster from Deck to GY" })
      if truthy(#ts) then
        g:sendToGrave(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
