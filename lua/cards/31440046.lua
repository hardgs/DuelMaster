-- GENERATED from src/game/scripts/gen/31440046.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(31440046, "Prank-Kids Rocksies", function(c)
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    description = "If sent to the GY as material: banish 1 card from your hand, then draw 1 card.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g.event.from == "monster"))) end,
    operation = function(g)
      local hand = g:hand(g.player)
      if truthy(#hand) then
        g:banish(hand[(g:random(#hand)) + 1])
      end
      if g:canDraw(g.player, 1) then
        g:draw(g.player, 1)
      end
    end,
  }
end)
