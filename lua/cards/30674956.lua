-- GENERATED from src/game/scripts/gen/30674956.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(30674956, "Wynn the Wind Charmer, Verdant", function(c)
  c:ignition{
    description = "Target 1 WIND monster in your opponent's GY: Special Summon it to your field.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and g:grave(g:opponentOf(g.player)).some(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "wind")) end)) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:grave(g:opponentOf(g.player)).filter(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "wind")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 WIND monster" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { player = g.player })
      end
    end,
  }
  c:trigger{
    event = "destroyed",
    range = { "grave" },
    description = "If this Link Summoned card is destroyed by battle or by an opponent card effect: add 1 WIND monster from your Deck to your hand.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and (g:deck(g.player).some(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "wind")) end))) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return (h.isMonster() and (tostring((truthy(h.attribute) and h.attribute or (""))).toLowerCase() == "wind")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 WIND monster to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
