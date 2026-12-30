-- GENERATED from src/game/scripts/gen/24010609.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(24010609, "Sky Striker Mecha Modules - Multirole", function(c)
  c:ignition{
    range = { "spell" },
    description = "Once per turn: target 1 other card you control; send it to the GY.",
    condition = function(g) return (#g:cards({ player = g.player, location = { "monster", "spell", "field" } }).filter(function(h) return (h.uid ~= g.card.uid) end) > 0) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:cards({ player = g.player, location = { "monster", "spell", "field" } }).filter(function(h) return (h.uid ~= g.card.uid) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Send 1 of your cards to the GY" })
      if truthy(#ts) then
        g:sendToGrave(ts)
      end
    end,
  }
end)
