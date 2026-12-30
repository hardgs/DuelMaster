-- GENERATED from src/game/scripts/gen/44508094.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(44508094, "Stardust Dragon", function(c)
  c:quick{
    description = "When a card/effect that would destroy a card(s) on the field is activated: Tribute this card; negate the activation and destroy that card.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and tostring((truthy(g.chainLink.effect.description) and g.chainLink.effect.description or (""))).toLowerCase().includes("destroy")) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
