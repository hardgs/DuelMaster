-- GENERATED from src/game/scripts/gen/59438930.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(59438930, "Ghost Ogre & Snow Rabbit", function(c)
  c:quick{
    range = { "hand" },
    description = "When a monster on the field activates its effect, or when a Spell/Trap that is already face-up on the field activates its effect (Quick Effect): You can send this card from your hand or field to the GY; destroy that card on the field. You can only use this effect of \"Ghost Ogre & Snow Rabbit\" once per turn.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and not (not truthy(g.chainLink.card))) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      if (((g.chainLink.card.location == "monster") or (g.chainLink.card.location == "spell")) or (g.chainLink.card.location == "field")) then
        g:destroy(g.chainLink.card)
      end
    end,
  }
end)
