-- GENERATED from src/game/scripts/gen/37742478.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(37742478, "Honest", function(c)
  c:ignition{
    description = "Return this face-up card to the hand.",
    condition = function(g) return (truthy(g.card) and (g.card.onField)) end,
    limit = { count = 1 },
    operation = function(g)
      g:toHand(g.card)
    end,
  }
end)
