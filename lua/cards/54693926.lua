-- GENERATED from src/game/scripts/gen/54693926.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(54693926, "Dark Ruler No More", function(c)
  c:activate{
    speed = 3,
    description = "Negate the effects of face-up monsters your opponent currently controls, until the end of this turn, also for the rest of this turn after this card resolves, your opponent takes no damage. Neither player can activate monster effects in response to this card's activation.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isMonster()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
