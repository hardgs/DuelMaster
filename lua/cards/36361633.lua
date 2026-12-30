-- GENERATED from src/game/scripts/gen/36361633.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(36361633, "Threatening Roar", function(c)
  c:activate{
    speed = 2,
    description = "Your opponent cannot declare an attack this turn.",
    operation = function(g)
      for _, m in ipairs(g:monsters(g:opponentOf(g.player))) do
        g:addProp(m, "cannot_attack", { duration = "end_turn" })
      end
    end,
  }
end)
