-- GENERATED from src/game/scripts/gen/55725117.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(55725117, "Prank-Kids Dropsies", function(c)
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    description = "If sent to the GY as material: gain 1000 LP.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g.event.from == "monster"))) end,
    operation = function(g)
      g:heal(g.player, 1000)
    end,
  }
end)
