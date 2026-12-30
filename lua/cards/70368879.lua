-- GENERATED from src/game/scripts/gen/70368879.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(70368879, "Upstart Goblin", function(c)
  c:activate{
    description = "Draw 1 card.",
    condition = function(g) return g:canDraw(g.player, 1) end,
    operation = function(g)
      g:draw(g.player, 1)
    end,
  }
end)
