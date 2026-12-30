-- GENERATED from src/game/scripts/gen/89463537.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(89463537, "Nekroz of Unicore", function(c)
  c:quick{
    range = { "hand" },
    description = "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned. You can discard this card, then target 1 \"Nekroz\" card in your GY, except \"Nekroz of Unicore\"; add it to your hand. You can only use this effect of \"Nekroz of Unicore\" once per turn. Negate the effects of face-up monsters on the field that were Special Summoned from the Extra Deck.",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
