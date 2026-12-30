-- GENERATED from src/game/scripts/gen/82732705.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(82732705, "Skill Drain", function(c)
  c:activate{
    speed = 3,
    description = "Activate by paying 1000 LP. Negate the effects of all face-up monsters while they are face-up on the field (but their effects can still be activated).",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
