-- GENERATED from src/game/scripts/gen/63977008.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(63977008, "Junk Synchron", function(c)
  c:trigger{
    event = "summoned",
    description = "When this card is Normal Summoned: Special Summon 1 Level 2 or lower monster from your GY in Defense Position.",
    condition = function(g) return (truthy((truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((g:freeMonsterZones(g.player) > 0)))) and (g:grave(g.player).some(function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 2)) end))) end,
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 2)) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your GY" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "defense" })
      end
    end,
  }
end)
