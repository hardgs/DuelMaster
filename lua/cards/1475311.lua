-- GENERATED from src/game/scripts/gen/1475311.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(1475311, "Allure of Darkness", function(c)
  c:activate{
    description = "Draw 2 cards.",
    condition = function(g) return g:canDraw(g.player, 2) end,
    operation = function(g)
      g:draw(g.player, 2)
    end,
  }
end)
