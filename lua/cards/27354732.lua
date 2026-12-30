-- GENERATED from src/game/scripts/gen/27354732.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(27354732, "Mythical Beast Jackal King", function(c)
  c:ignition{
    description = "Destroy this card: take 1 mythical beast card (Pendulum approximation).",
    condition = function(g) return (g:deck(g.player).some(function(h) return h.name.toLowerCase().includes("mythical beast") end) or g:extraDeck(g.player).some(function(h) return h.name.toLowerCase().includes("mythical beast") end)) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = aconcat(g:deck(g.player), g:extraDeck(g.player)).filter(function(h) return h.name.toLowerCase().includes("mythical beast") end)
      if not truthy(#pool) then
        return
      end
      g:destroy(g.card)
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Take 1 card" })
      if truthy(#ts) then
        if (ts[1].isMonster() and (g:freeMonsterZones(g.player) > 0)) then
          g:specialSummon(ts[1])
        else
          g:toHand(ts[1])
          g:shuffle(g.player)
        end
      end
    end,
  }
end)
