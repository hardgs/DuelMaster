-- GENERATED from src/game/scripts/gen/21502796.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(21502796, "Ryko, Lightsworn Hunter", function(c)
  c:trigger{
    event = "flipped",
    description = "FLIP: Destroy 1 card on the field, then send the top 3 cards of your Deck to the GY.",
    operation = function(g)
      local pool = g:cards({ player = "both", location = { "monster", "spell", "field" } }).filter(function(h) return (h.uid ~= g.card.uid) end)
      if truthy(#pool) then
        local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Destroy 1 card on the field" })
        if truthy(#ts) then
          g:destroy(ts)
        end
      end
      g:mill(g.player, 3)
    end,
  }
end)
