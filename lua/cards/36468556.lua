-- GENERATED from src/game/scripts/gen/36468556.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(36468556, "Ceasefire", function(c)
  c:activate{
    description = "Inflict 500 damage to your opponent.",
    operation = function(g)
      g:damage(g:opponentOf(g.player), 500)
    end,
  }
end)
