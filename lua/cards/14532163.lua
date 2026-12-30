-- GENERATED from src/game/scripts/gen/14532163.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(14532163, "Lightning Storm", function(c)
  c:activate{
    description = "Destroy all Attack Position monsters your opponent controls.",
    operation = function(g)
      g:destroy(g:monsters(g:opponentOf(g.player)).filter(function(h) return h.inAttackPosition() end))
    end,
  }
end)
