-- GENERATED from src/game/scripts/gen/78552773.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(78552773, "Supay", function(c)
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    description = "If sent from the field to the GY by a card effect: Special Summon 1 \"oracle of the sun\" from your Deck.",
    condition = function(g) return (truthy((truthy((truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g.event.from == "monster")))) and (g:deck(g.player).some(function(h) return h.name.toLowerCase().includes("oracle of the sun") end)))) and ((g:freeMonsterZones(g.player) > 0))) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return h.name.toLowerCase().includes("oracle of the sun") end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 oracle of the sun" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
end)
