-- GENERATED from src/game/scripts/gen/16051717.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(16051717, "Assault Blackwing - Raikiri the Rain Shower", function(c)
  c:ignition{
    description = "Destroy up to 2 cards your opponent controls (up to the number of other Blackwings you control).",
    condition = function(g) return (#g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } }) > 0) end,
    limit = { count = 1 },
    operation = function(g)
      local k = math.min(2, #g:monsters(g.player).filter(function(h) return (h.name.toLowerCase().includes("blackwing") and (h.uid ~= g.card.uid)) end))
      if (k < 1) then
        return
      end
      local pool = g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = k, title = (("Destroy up to " .. k) .. " opponent card(s)") })
      if truthy(#ts) then
        g:destroy(ts)
      end
    end,
  }
end)
