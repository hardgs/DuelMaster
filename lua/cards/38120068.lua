-- GENERATED from src/game/scripts/gen/38120068.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(38120068, "Trade-In", function(c)
  c:activate{
    description = "Discard 1 Level 8 monster; draw 2 cards.",
    condition = function(g) return ((#g:hand(g.player) > 0) and g:canDraw(g.player, 2)) end,
    cost = function(g)
      local pool = g:hand(g.player).filter(function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) >= 8)) end)
      if not truthy(#pool) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#ts) then
        return false
      end
      g:discard(ts[1], { reason = "cost" })
    end,
    operation = function(g)
      g:draw(g.player, 2)
    end,
  }
end)
