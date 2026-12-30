-- GENERATED from src/game/scripts/gen/59744639.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(59744639, "Windstorm of Etaqua", function(c)
  c:activate{
    speed = 2,
    description = "Change the battle positions of all face-up monsters your opponent controls.",
    operation = function(g)
      for _, m in ipairs(g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end)) do
        g:changePosition(m, (m.inAttackPosition() and "defense" or "attack"))
      end
    end,
  }
end)
