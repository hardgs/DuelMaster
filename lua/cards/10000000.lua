-- GENERATED from src/game/scripts/gen/10000000.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(10000000, "Obelisk the Tormentor", function(c)
  c:ignition{
    description = "Tribute 2 monsters: destroy all monsters your opponent controls.",
    condition = function(g) return ((#g:monsters(g.player).filter(function(h) return (h.uid ~= g.card.uid) end) >= 2) and (#g:monsters(g:opponentOf(g.player)) > 0)) end,
    limit = { count = 1 },
    cost = function(g)
      local pool = g:monsters(g.player).filter(function(h) return (h.uid ~= g.card.uid) end)
      if (#pool < 2) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 2, max = 2, title = "Tribute 2 monster(s)" })
      if (#ts < 2) then
        return false
      end
      for _, t in ipairs(ts) do
        g:sendToGrave(t, { reason = "tribute" })
      end
    end,
    operation = function(g)
      g:destroy(g:monsters(g:opponentOf(g.player)))
    end,
  }
end)
