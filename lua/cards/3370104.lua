-- GENERATED from src/game/scripts/gen/3370104.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(3370104, "Cyber Phoenix", function(c)
  c:trigger{
    event = "battle_destroyed",
    range = { "grave" },
    description = "When destroyed by battle and sent to the GY: draw 1 card.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    operation = function(g)
      if g:canDraw(g.player, 1) then
        g:draw(g.player, 1)
      end
    end,
  }
end)
