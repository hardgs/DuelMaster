-- GENERATED from src/game/scripts/gen/3149764.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(3149764, "Tutan Mask", function(c)
  c:activate{
    speed = 3,
    description = "When a Spell/Trap Card is activated that targets exactly 1 Zombie monster on the field (and no other cards): Negate the activation, and if you do, destroy it.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
