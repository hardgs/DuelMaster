-- GENERATED from src/game/scripts/gen/73178098.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(73178098, "Ego Boost", function(c)
  c:activate{
    speed = 1,
    description = "Target 1 face-up monster on the field; it gains 1000 ATK until the end of this turn.",
    condition = function(g) return g:monsters("both").some(function(h) return not truthy(h.raw.faceDown) end) end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Boost 1 monster" })
      if truthy(#ts) then
        g:modifyStat(ts[1], { atk = 1000 }, { duration = "end_turn" })
      end
    end,
  }
end)
