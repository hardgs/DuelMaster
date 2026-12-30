-- GENERATED from src/game/scripts/gen/38275183.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(38275183, "Spell Shield Type-8", function(c)
  c:activate{
    speed = 3,
    description = "Activate 1 of these effects.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isSpell()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
