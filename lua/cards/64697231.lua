-- GENERATED from src/game/scripts/gen/64697231.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(64697231, "Trap Dustshoot", function(c)
  c:activate{
    speed = 2,
    description = "If your opponent has 4+ cards in their hand: look at their hand, return 1 Monster to its owner's hand/deck.",
    condition = function(g) return ((#g:hand(g:opponentOf(g.player)) >= 4) and g:hand(g:opponentOf(g.player)).some(function(h) return h.isMonster() end)) end,
    operation = function(g)
      local pool = g:hand(g:opponentOf(g.player)).filter(function(h) return h.isMonster() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Return 1 Monster to their hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
