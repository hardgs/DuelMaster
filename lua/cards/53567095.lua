-- GENERATED from src/game/scripts/gen/53567095.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(53567095, "Icarus Attack", function(c)
  c:activate{
    speed = 2,
    description = "Tribute 1 winged beast monster, then target 1 card on the field; destroy it.",
    condition = function(g) return (g:monsters(g.player).some(function(h) return (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "winged beast") end) and (#g:cards({ player = "both", location = { "monster", "spell", "field" } }) > 0)) end,
    operation = function(g)
      local trib = g:monsters(g.player).filter(function(h) return (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "winged beast") end)
      if not truthy(#trib) then
        return
      end
      local tt = g:selectCards({ from = trib, min = 1, max = 1, title = "Tribute 1 winged beast monster" })
      if not truthy(#tt) then
        return
      end
      g:sendToGrave(tt[1], { reason = "tribute" })
      local pool = g:cards({ player = "both", location = { "monster", "spell", "field" } }).filter(function(h) return (h.uid ~= g.card.uid) end)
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
