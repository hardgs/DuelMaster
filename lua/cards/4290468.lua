-- GENERATED from src/game/scripts/gen/4290468.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(4290468, "Splendid Rose", function(c)
  c:ignition{
    description = "Banish 1 Plant monster from your GY: halve 1 face-up opponent monster's ATK (end of turn).",
    condition = function(g) return (g:grave(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "plant")) end) and (#g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end) > 0)) end,
    limit = { count = 1 },
    cost = function(g)
      local pool = g:grave(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "plant")) end)
      if not truthy(#pool) then
        return false
      end
      g:banish(pool[1], { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Halve 1 monster's ATK" })
      if truthy(#ts) then
        g:modifyStat(ts[1], { atk = (-math.floor((ts[1].atk / 2))) }, { duration = "end_turn" })
      end
    end,
  }
end)
