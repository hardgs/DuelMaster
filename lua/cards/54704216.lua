-- GENERATED from src/game/scripts/gen/54704216.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(54704216, "Nightmare Wheel", function(c)
  c:activate{
    description = "Inflict 500 damage to your opponent.",
    operation = function(g)
      g:damage(g:opponentOf(g.player), 500)
    end,
  }
end)
