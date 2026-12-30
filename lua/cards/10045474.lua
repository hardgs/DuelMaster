-- GENERATED from src/game/scripts/gen/10045474.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(10045474, "Infinite Impermanence", function(c)
  c:activate{
    speed = 3,
    description = "Target 1 face-up monster your opponent controls; negate its effects (until the end of this turn), then, if this card was Set before activation and is on the field at resolution, for the rest of this turn all other Spell/Trap effects in this column are negated. If you control no cards, you can activate this card from your hand.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
