-- GENERATED from src/game/scripts/gen/48130397.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(48130397, "Super Polymerization", function(c)
  c:activate{
    description = "Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your hand or field or the opponent field as material (approximation: pick any 2).",
    cost = function(g)
      local hs = g:selectCards({ from = g:hand(g.player), min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#hs) then
        return false
      end
      g:discard(hs[1], { reason = "cost" })
    end,
    condition = function(g) return (g:extraDeck(g.player).some(function(h) return h.isFusion() end) and (g:freeMonsterZones(g.player) > 0)) end,
    operation = function(g)
      local mats = aconcat(g:hand(g.player).filter(function(h) return h.isMonster() end), g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end), g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end))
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
