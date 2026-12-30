-- GENERATED from src/game/scripts/gen/4178474.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(4178474, "Raigeki Break", function(c)
  c:activate{
    speed = 2,
    description = "Discard 1 card, then target 1 card on the field; destroy it.",
    condition = function(g) return ((#g:hand(g.player) > 0) and (#g:cards({ player = "both", location = { "monster", "spell", "field" } }) > 0)) end,
    cost = function(g)
      local hs = g:selectCards({ from = g:hand(g.player), min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#hs) then
        return false
      end
      g:discard(hs[1], { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:cards({ player = "both", location = { "monster", "spell", "field" } })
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
