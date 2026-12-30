-- GENERATED from src/game/scripts/gen/87910978.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(87910978, "Brain Control", function(c)
  c:activate{
    description = "Pay 800 LP, then Target 1 face-up monster your opponent controls; take control of it until the End Phase (approximated: it cannot attack or change position while controlled).",
    condition = function(g) return ((g:lp(g.player) > 800) and (#g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end) > 0)) end,
    cost = function(g)
      g:damage(g.player, 800, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Take control of 1 monster" })
      if not truthy(#ts) then
        return
      end
      g:addProp(ts[1], "cannot_attack", { duration = "end_turn" })
      g:addProp(ts[1], "cannot_change_position", { duration = "end_turn" })
      g:log("Control change approximated: the monster cannot attack or change position this turn.")
    end,
  }
end)
