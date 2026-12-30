-- GENERATED from src/game/scripts/gen/68468459.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(68468459, "Fallen of Albaz", function(c)
  c:trigger{
    event = "summoned",
    description = "If this card is Normal or Special Summoned: discard 1 card; Fusion Summon 1 Fusion Monster from your Extra Deck using monsters from either field as material.",
    condition = function(g) return (truthy((truthy((truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((#g:hand(g.player) > 0)))) and (g:extraDeck(g.player).some(function(h) return h.isFusion() end)))) and ((g:freeMonsterZones(g.player) > 0))) end,
    operation = function(g)
      local hs = g:selectCards({ from = g:hand(g.player), min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#hs) then
        return
      end
      g:discard(hs[1], { reason = "cost" })
      local mats = aconcat(g:hand(g.player).filter(function(h) return h.isMonster() end), g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end))
      if (#mats < 2) then
        return
      end
      local picked = g:selectCards({ from = mats, min = 2, max = 2, title = "Choose 2 Fusion Materials" })
      if (#picked < 2) then
        return
      end
      local fusions = g:extraDeck(g.player).filter(function(h) return h.isFusion() end)
      local f = g:selectCards({ from = fusions, min = 1, max = 1, title = "Choose 1 Fusion Monster to Summon" })
      if not truthy(#f) then
        return
      end
      for _, p in ipairs(picked) do
        g:sendToGrave(p, { reason = "material" })
      end
      g:specialSummon(f[1])
    end,
  }
end)
