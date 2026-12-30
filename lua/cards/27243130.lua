-- GENERATED from src/game/scripts/gen/27243130.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(27243130, "Forbidden Lance", function(c)
  c:activate{
    speed = 1,
    description = "Target 1 face-up monster on the field; it loses 800 ATK until the end of this turn.",
    condition = function(g) return g:monsters("both").some(function(h) return not truthy(h.raw.faceDown) end) end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Weaken 1 monster" })
      if truthy(#ts) then
        g:modifyStat(ts[1], { atk = (-800) }, { duration = "end_turn" })
      end
    end,
  }
end)
