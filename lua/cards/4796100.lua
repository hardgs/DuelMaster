-- GENERATED from src/game/scripts/gen/4796100.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(4796100, "Chimera the Flying Mythical Beast", function(c)
  c:trigger{
    event = "destroyed",
    description = "When this card is destroyed: Special Summon 1 matching monster from your GY.",
    condition = function(g) return (truthy((truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g:freeMonsterZones(g.player) > 0)))) and (g:grave(g.player).some(function(h) return (h.isMonster() and h.name.toLowerCase().includes("berfomet")) end))) end,
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return (h.isMonster() and h.name.toLowerCase().includes("berfomet")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your GY" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
end)
