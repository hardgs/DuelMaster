-- GENERATED from src/game/scripts/gen/95440946.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(95440946, "Eldlich the Golden Lord", function(c)
  c:ignition{
    description = "Send this card and 1 Spell/Trap from your hand to the GY: send 1 card on the field to the GY.",
    condition = function(g) return (g:hand(g.player).some(function(h) return (h.isSpell() or h.isTrap()) end) and (#g:cards({ player = "both", location = { "monster", "spell", "field" } }).filter(function(h) return (h.uid ~= g.card.uid) end) > 0)) end,
    limit = { count = 1 },
    cost = function(g)
      local pool = g:hand(g.player).filter(function(h) return (h.isSpell() or h.isTrap()) end)
      if not truthy(#pool) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Send 1 Spell/Trap from your hand to the GY" })
      if not truthy(#ts) then
        return false
      end
      g:sendToGrave(ts[1], { reason = "cost" })
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:cards({ player = "both", location = { "monster", "spell", "field" } })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Send 1 card on the field to the GY" })
      if truthy(#ts) then
        g:sendToGrave(ts)
      end
    end,
  }
end)
