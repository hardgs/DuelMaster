-- GENERATED from src/game/scripts/gen/14087893.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(14087893, "Book of Moon", function(c)
  c:activate{
    speed = 1,
    description = "Target 1 face-up monster on the field; change it to face-down Defense Position.",
    condition = function(g) return g:monsters("both").some(function(h) return not truthy(h.raw.faceDown) end) end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Change 1 monster to face-down Defense" })
      if truthy(#ts) then
        g:changePosition(ts[1], "facedown")
      end
    end,
  }
end)
