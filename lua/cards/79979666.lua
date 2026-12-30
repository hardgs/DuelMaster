-- GENERATED from src/game/scripts/gen/79979666.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(79979666, "Elemental HERO Bubbleman", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: draw 2 cards.",
    condition = function(g) return g:canDraw(g.player, 2) end,
    operation = function(g)
      g:draw(g.player, 2)
    end,
  }
end)
