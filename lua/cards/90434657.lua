-- GENERATED from src/game/scripts/gen/90434657.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(90434657, "Imperial Tombs of Necrovalley", function(c)
  c:activate{
    speed = 3,
    description = "When a Spell Card, Trap Card, or monster effect is activated, while both a \"Gravekeeper's\" monster and \"Necrovalley\" are on the field: Negate the activation, and if you do, destroy it. You can only activate 1 \"Imperial Tombs of Necrovalley\" per turn.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isMonster()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
