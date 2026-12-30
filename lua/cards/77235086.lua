-- GENERATED from src/game/scripts/gen/77235086.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(77235086, "Cyber Angel Benten", function(c)
  c:ignition{
    range = { "hand" },
    description = "Ritual Summon this card (approximation): tribute monsters from your hand/field with total Level >= its Level.",
    condition = function(g) return (g:freeMonsterZones(g.player) > 0) end,
    limit = { count = 1, per = "duel" },
    operation = function(g)
      local pool = aconcat(g:hand(g.player).filter(function(h) return (h.isMonster() and (h.uid ~= g.card.uid)) end), g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end))
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = #pool, title = "Tribute monsters for the Ritual Summon" })
      if not truthy(#ts) then
        return
      end
      local total = 0
      for _, t in ipairs(ts) do
        total = total + tonumber((truthy(t.level) and t.level or (0)))
      end
      if truthy((truthy(0) and ((total < 0)))) then
        g:log((("Total Level too low (" .. total) .. " < 0)"))
        return
      end
      for _, t in ipairs(ts) do
        g:sendToGrave(t, { reason = "tribute" })
      end
      g:specialSummon(g.card, { position = "attack" })
    end,
  }
end)
