-- GENERATED from src/game/scripts/gen/14878871.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(14878871, "Rescue Cat", function(c)
  c:quick{
    range = { "hand" },
    description = "You can send this card to the GY; Special Summon 2 Level 3 or lower Beast monsters from your Deck, but their effects are negated, also they are destroyed during the End Phase. You can only use this effect of \"Rescue Cat\" once per turn.",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
