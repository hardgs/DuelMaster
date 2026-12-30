-- GENERATED from src/game/scripts/gen/4031928.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(4031928, "Change of Heart", function(c)
  c:activate{
    speed = 1,
    description = "Target 1 monster your opponent controls; take control until the End Phase (approximated: cannot attack or change position).",
    condition = function(g) return (#g:monsters(g:opponentOf(g.player)) > 0) end,
    operation = function(g)
      local pool = g:monsters(g:opponentOf(g.player))
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Take control of 1 monster" })
      if truthy(#ts) then
        g:addProp(ts[1], "cannot_attack", { duration = "end_turn" })
        g:addProp(ts[1], "cannot_change_position", { duration = "end_turn" })
        g:log("Control change approximated.")
      end
    end,
  }
end)
