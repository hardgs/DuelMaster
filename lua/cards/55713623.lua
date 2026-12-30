-- GENERATED from src/game/scripts/gen/55713623.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(55713623, "Shrink", function(c)
  c:activate{
    speed = 1,
    description = "Target 1 face-up monster on the field; its original ATK becomes halved until the end of this turn.",
    condition = function(g) return g:monsters("both").some(function(h) return not truthy(h.raw.faceDown) end) end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Halve 1 monster's ATK" })
      if truthy(#ts) then
        g:modifyStat(ts[1], { setAtk = math.floor((ts[1].baseAtk / 2)) }, { duration = "end_turn" })
      end
    end,
  }
end)
