-- GENERATED from src/game/scripts/gen/50321796.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(50321796, "Brionac, Dragon of the Ice Barrier", function(c)
  c:ignition{
    description = "Discard up to 3 cards: return that many cards your opponent controls to the hand.",
    condition = function(g) return ((#g:hand(g.player) > 0) and (#g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } }) > 0)) end,
    limit = { count = 1 },
    cost = function(g)
      local ts = g:selectCards({ from = g:hand(g.player), min = 1, max = math.min(3, #g:hand(g.player)), title = "Discard up to 3 cards" })
      if not truthy(#ts) then
        return false
      end
      g:setFlag(g.card, "brionacN", #ts)
      g:discard(ts, { reason = "cost" })
    end,
    operation = function(g)
      local k = (function()
    local v_1 = g:flag(g.card, "brionacN")
    if truthy(v_1) then
      return v_1
    else
      return (1)
    end
  end)()
      local pool = g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = k, title = (("Return " .. k) .. " card(s) to the hand") })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
