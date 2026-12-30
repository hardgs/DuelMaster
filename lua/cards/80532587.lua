-- GENERATED from src/game/scripts/gen/80532587.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(80532587, "Elder Entity N'tss", function(c)
  c:ignition{
    description = "Once per turn: Special Summon 1 Level 4 monster from your hand.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and g:hand(g.player).some(function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 4)) end)) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:hand(g.player).filter(function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 4)) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 Level 4 monster" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    description = "If this card is sent to the GY: destroy 1 card on the field.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((#g:cards({ player = "both", location = { "monster", "spell", "field" } }) > 0))) end,
    operation = function(g)
      local pool = g:cards({ player = "both", location = { "monster", "spell", "field" } })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Destroy 1 card on the field" })
      if truthy(#ts) then
        g:destroy(ts)
      end
    end,
  }
end)
