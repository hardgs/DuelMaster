-- GENERATED from src/game/scripts/gen/94192409.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(94192409, "Compulsory Evacuation Device", function(c)
  c:activate{
    speed = 2,
    description = "Target 1 monster on the field; return it to the hand.",
    condition = function(g) return (#g:monsters("both") > 0) end,
    operation = function(g)
      local pool = g:monsters("both")
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Return 1 monster to the hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
