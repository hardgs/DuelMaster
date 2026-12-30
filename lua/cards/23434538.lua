-- GENERATED from src/game/scripts/gen/23434538.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(23434538, "Maxx \"C\"", function(c)
  c:quick{
    range = { "hand" },
    description = "During either player's turn: You can send this card from your hand to the Graveyard; this turn, each time your opponent Special Summons a monster(s), immediately draw 1 card. You can only use 1 \"Maxx \"C\"\" per turn.",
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
