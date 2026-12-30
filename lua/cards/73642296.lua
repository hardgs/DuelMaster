-- GENERATED from src/game/scripts/gen/73642296.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(73642296, "Ghost Belle & Haunted Mansion", function(c)
  c:quick{
    range = { "hand" },
    description = "When a card or effect is activated that includes any of these effects (Quick Effect): You can discard this card; negate that activation.\r",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
