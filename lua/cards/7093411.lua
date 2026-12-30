-- GENERATED from src/game/scripts/gen/7093411.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(7093411, "Crystal Beast Sapphire Pegasus", function(c)
  c:trigger{
    event = "summoned",
    description = "When this card is Summoned: place 1 \"crystal beast\" monster in your Spell & Trap Zone (approximated: add it to your hand).",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and (aconcat(g:hand(g.player), g:deck(g.player), g:grave(g.player)).some(function(h) return h.name.toLowerCase().includes("crystal beast") end))) end,
    operation = function(g)
      local pool = aconcat(g:hand(g.player), g:deck(g.player), g:grave(g.player)).filter(function(h) return h.name.toLowerCase().includes("crystal beast") end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Place 1 crystal beast monster" })
      if not truthy(#ts) then
        return
      end
      if (ts[1].location == "deck") then
        g:shuffle(g.player)
      end
      if (ts[1].location ~= "hand") then
        g:toHand(ts[1])
      end
    end,
  }
end)
