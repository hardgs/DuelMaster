-- GENERATED from src/game/scripts/gen/81674782.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(81674782, "Dimensional Fissure", function(c)
  c:trigger{
    event = "sent_to_grave",
    range = { "field" },
    mandatory = true,
    description = "Any monster sent to the GY is banished instead.",
    condition = function(g) return (truthy((truthy((truthy(g.event.card) and (g.event.card.isMonster()))) and ((g.event.card.location == "grave")))) and (({ "monster", "spell", "field" }).includes(tostring((truthy(g.event.from) and g.event.from or ("")))))) end,
    operation = function(g)
      g:banish(g.event.card)
    end,
  }
end)
