-- GENERATED from src/game/scripts/gen/57116033.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(57116033, "Winged Kuriboh", function(c)
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    mandatory = true,
    description = "If this card is destroyed and sent to the GY: you take no battle damage for the rest of the turn.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g.event.from == "monster"))) end,
    operation = function(g)
      g:noBattleDamage(g.player)
    end,
  }
end)
