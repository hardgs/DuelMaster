-- GENERATED from src/game/scripts/gen/51452091.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(51452091, "Royal Decree", function(c)
  c:activate{
    speed = 3,
    description = "Negate all other Trap effects on the field.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
