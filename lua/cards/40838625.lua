-- GENERATED from src/game/scripts/gen/40838625.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(40838625, "Quaking Mirror Force", function(c)
  c:trigger{
    event = "attack_declared",
    speed = 2,
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      for _, m in ipairs(g:monsters(g:opponentOf(g.player)).filter(function(h) return h.inAttackPosition() end)) do
        g:changePosition(m, "facedown")
      end
    end,
    description = "When an opponent monster declares an attack: change all their Attack Position monsters to face-down Defense Position.",
  }
end)
