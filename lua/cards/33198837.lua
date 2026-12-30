-- GENERATED from src/game/scripts/gen/33198837.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(33198837, "Naturia Beast", function(c)
  c:quick{
    description = "When a Spell Card is activated: send the top 2 cards of your Deck to the GY; negate the activation and destroy it.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isSpell()) end,
    cost = function(g)
      g:mill(g.player, 2)
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
