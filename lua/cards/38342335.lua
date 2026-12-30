-- GENERATED from src/game/scripts/gen/38342335.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(38342335, "Knightmare Unicorn", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: draw 1 card.",
    condition = function(g) return g:canDraw(g.player, 1) end,
    operation = function(g)
      g:draw(g.player, 1)
    end,
  }
end)
