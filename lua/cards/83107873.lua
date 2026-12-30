-- GENERATED from src/game/scripts/gen/83107873.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(83107873, "Thunder Dragonhawk", function(c)
  c:ignition{
    range = { "hand" },
    description = "Discard this card: Special Summon 1 matching monster from your GY or banishment.",
    condition = function(g) return (g:grave(g.player).some(function(h) return (h.isMonster() and h.name.toLowerCase().includes("thunder dragon")) end) or g:banished(g.player).some(function(h) return (h.isMonster() and h.name.toLowerCase().includes("thunder dragon")) end)) end,
    cost = function(g)
      g:discard(g.card, { reason = "cost" })
    end,
    operation = function(g)
      if (g:freeMonsterZones(g.player) < 1) then
        return
      end
      local pool = aconcat(g:grave(g.player).filter(function(h) return (h.isMonster() and h.name.toLowerCase().includes("thunder dragon")) end), g:banished(g.player).filter(function(h) return (h.isMonster() and h.name.toLowerCase().includes("thunder dragon")) end)).filter(function(h) return (h.uid ~= g.card.uid) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 matching monster" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
end)
