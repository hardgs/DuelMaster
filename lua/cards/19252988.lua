-- GENERATED from src/game/scripts/gen/19252988.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(19252988, "Trap Jammer", function(c)
  c:activate{
    speed = 3,
    description = "When your opponent activates a Trap Card during the Battle Phase: Negate the activation, and if you do, destroy it.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
