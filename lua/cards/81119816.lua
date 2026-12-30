-- GENERATED from src/game/scripts/gen/81119816.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(81119816, "Prank-Kids Fansies", function(c)
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    description = "If sent to the GY as material: send 1 \"prank-kids\" card from your Deck to the GY.",
    condition = function(g) return (truthy((truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g.event.from == "monster")))) and (g:deck(g.player).some(function(h) return h.name.toLowerCase().includes("prank-kids") end))) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return h.name.toLowerCase().includes("prank-kids") end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Send 1 prank-kids card to GY" })
      if truthy(#ts) then
        g:sendToGrave(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
