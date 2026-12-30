-- GENERATED from src/game/scripts/gen/25789292.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(25789292, "Forbidden Chalice", function(c)
  c:activate{
    speed = 3,
    description = "Target 1 face-up monster on the field; until the end of this turn, that target gains 400 ATK, but its effects are negated.",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
