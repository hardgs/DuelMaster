-- GENERATED from src/game/scripts/gen/52687916.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(52687916, "Trishula, Dragon of the Ice Barrier", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: banish 1 card from the opponent's hand (random), 1 from their field and 1 from their GY.",
    operation = function(g)
      local hand = g:hand(g:opponentOf(g.player))
      if truthy(#hand) then
        g:banish(hand[(g:random(#hand)) + 1])
      end
      local f = g:monsters(g:opponentOf(g.player)).sort(function(a, b) return (b.atk - a.atk) end)[1]
      if truthy(f) then
        g:banish(f)
      end
      local gy = g:grave(g:opponentOf(g.player))
      if truthy(#gy) then
        g:banish(gy[#gy])
      end
    end,
  }
end)
