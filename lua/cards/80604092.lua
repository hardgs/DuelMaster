-- GENERATED from src/game/scripts/gen/80604092.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(80604092, "Ultimate Offering", function(c)
  c:ignition{
    range = { "spell" },
    description = "Pay 500 LP: Special Summon 1 monster from your hand (Normal Summon approximation).",
    condition = function(g) return (((g:lp(g.player) > 500) and g:hand(g.player).some(function(h) return h.isMonster() end)) and (g:freeMonsterZones(g.player) > 0)) end,
    limit = { count = 2 },
    cost = function(g)
      g:damage(g.player, 500, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:hand(g.player).filter(function(h) return h.isMonster() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Summon 1 monster from your hand" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
end)
