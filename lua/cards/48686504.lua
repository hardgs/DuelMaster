-- GENERATED from src/game/scripts/gen/48686504.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(48686504, "Lonefire Blossom", function(c)
  c:ignition{
    description = "Send/Tribute this card: Special Summon 1 matching monster(s) from your Deck.",
    condition = function(g) return ((g:freeMonsterZones(g.player) >= 1) and g:deck(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "plant")) end)) end,
    limit = { count = 1 },
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "plant")) end)
      if (#pool < 1) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster(s) from Deck" })
      for _, t in ipairs(ts) do
        g:specialSummon(t, { position = "defense" })
      end
    end,
  }
end)
