-- GENERATED from src/game/scripts/gen/50954680.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(50954680, "Crystal Wing Synchro Dragon", function(c)
  c:quick{
    description = "When a monster effect is activated: negate the activation and destroy that monster.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isMonster()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
