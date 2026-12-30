-- GENERATED from src/game/scripts/gen/74848038.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(74848038, "Monster Reincarnation", function(c)
  c:activate{
    description = "Discard 1 card, then target 1 monster in your GY; add it to your hand.",
    condition = function(g) return ((#g:hand(g.player) > 0) and g:grave(g.player).some(function(h) return h.isMonster() end)) end,
    cost = function(g)
      local ts = g:selectCards({ from = g:hand(g.player), min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#ts) then
        return false
      end
      g:discard(ts[1], { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:grave(g.player).filter(function(h) return h.isMonster() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 monster from your GY to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
