-- GENERATED from src/game/scripts/gen/42141493.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(42141493, "Mulcharmy Fuwalos", function(c)
  c:quick{
    range = { "hand" },
    description = "If you control no cards (Quick Effect): You can discard this card; apply these effects this turn.\r",
    condition = function(g) return true end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
      g:setFlag(g.card, "maxx", g.turn)
    end,
    operation = function(g)
    end,
  }
  c:trigger{
    event = "special_summoned",
    range = { "grave" },
    description = "Each time your opponent Special Summons this turn: draw 1 card.",
    condition = function(g) return (truthy(((g:flag(g.card, "maxx") == g.turn) and g.eventCard)) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      g:draw(g.player, 1)
    end,
  }
end)
