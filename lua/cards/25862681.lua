-- GENERATED from src/game/scripts/gen/25862681.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(25862681, "Ancient Fairy Dragon", function(c)
  c:ignition{
    description = "Once per turn: Special Summon 1 Level 4 or lower monster from your hand.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and g:hand(g.player).some(function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 4)) end)) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:hand(g.player).filter(function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 4)) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your hand" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
end)
