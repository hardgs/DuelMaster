-- GENERATED from src/game/scripts/gen/63356631.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(63356631, "Phoenix Wing Wind Blast", function(c)
  c:activate{
    speed = 2,
    description = "Discard 1 card, then target 1 card your opponent controls; place it on top of the Deck.",
    condition = function(g) return ((#g:hand(g.player) > 0) and (#g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } }) > 0)) end,
    cost = function(g)
      local hs = g:selectCards({ from = g:hand(g.player), min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#hs) then
        return false
      end
      g:discard(hs[1], { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Place 1 card on top of the Deck" })
      if truthy(#ts) then
        g:toDeck(ts, { position = "top" })
      end
    end,
  }
end)
