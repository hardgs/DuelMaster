-- GENERATED from src/game/scripts/gen/19230408.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(19230408, "Offerings to the Doomed", function(c)
  c:activate{
    speed = 1,
    description = "Target 1 face-up monster on the field; destroy it (skip Draw Phase not simulated).",
    condition = function(g) return g:monsters("both").some(function(h) return not truthy(h.raw.faceDown) end) end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Destroy 1 monster" })
      if truthy(#ts) then
        g:destroy(ts)
      end
    end,
  }
end)
