-- GENERATED from src/game/scripts/gen/9411399.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(9411399, "Destiny HERO - Malicious", function(c)
  c:ignition{
    range = { "grave" },
    description = "Banish this card from your GY: Special Summon 1 destiny hero - malicious monster from your GY.",
    condition = function(g) return (g:grave(g.player).some(function(h) return ((h.isMonster() and (h.uid ~= g.card.uid)) and h.name.toLowerCase().includes("destiny hero - malicious")) end) and (g:freeMonsterZones(g.player) > 0)) end,
    cost = function(g)
      g:banish(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return ((h.isMonster() and (h.uid ~= g.card.uid)) and h.name.toLowerCase().includes("destiny hero - malicious")) end)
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
