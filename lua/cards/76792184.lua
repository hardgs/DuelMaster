-- GENERATED from src/game/scripts/gen/76792184.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(76792184, "Black Magic Ritual", function(c)
  c:activate{
    description = "Ritual Summon 1 magician of black chaos Ritual Monster (tribute monsters from your hand/field with total Level >= 8 as approximation).",
    condition = function(g) return (((g:freeMonsterZones(g.player) > 0) and not (not truthy(g:deck(g.player, function(h) return (({ { "magician of black chaos" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) and h.isRitual()) end)[1]))) or not (not truthy(g:hand(g.player, function(h) return (({ { "magician of black chaos" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) and h.isRitual()) end)[1]))) end,
    operation = function(g)
      local pool = aconcat(g:hand(g.player).filter(function(h) return h.isMonster() end), g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end))
      if not truthy(#pool) then
        return
      end
      local need = 8
      local total = 0
      local chosen = {  }
      local ts = g:selectCards({ from = pool, min = 1, max = #pool, title = ("Tribute monsters with total Level" .. (truthy(need) and (" >= " .. need) or " of the Ritual Monster")) })
      if not truthy(#ts) then
        return
      end
      for _, t in ipairs(ts) do
        total = total + tonumber((truthy(t.level) and t.level or (0)))
      end
      if truthy((truthy(need) and ((total < need)))) then
        g:log("Total Level too low")
        return
      end
      for _, t in ipairs(ts) do
        g:sendToGrave(t, { reason = "tribute" })
      end
      local target = aconcat(g:hand(g.player).filter(function(h) return (h.isRitual() and h.name.toLowerCase().includes("magician of black chaos")) end), g:deck(g.player).filter(function(h) return (h.isRitual() and h.name.toLowerCase().includes("magician of black chaos")) end))[1]
      if not truthy(target) then
        g:log("No matching Ritual Monster")
        return
      end
      g:specialSummon(target, { position = "attack" })
    end,
  }
end)
