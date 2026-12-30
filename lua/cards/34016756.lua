-- GENERATED from src/game/scripts/gen/34016756.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(34016756, "Riryoku", function(c)
  c:activate{
    description = "Target 2 face-up monsters: halve the ATK of 1 and add that lost ATK to the other (until end of turn).",
    condition = function(g) return (#g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end) >= 2) end,
    operation = function(g)
      local pool = g:monsters("both").filter(function(h) return not truthy(h.raw.faceDown) end)
      local a = g:selectCards({ from = pool, min = 1, max = 1, title = "Halve 1 monster's ATK" })
      if not truthy(#a) then
        return
      end
      local b = g:selectCards({ from = pool.filter(function(h) return (h.uid ~= a[1].uid) end), min = 1, max = 1, title = "Add the lost ATK to 1 monster" })
      if not truthy(#b) then
        return
      end
      local half = math.floor((a[1].atk / 2))
      g:modifyStat(a[1], { atk = (-half) }, { duration = "end_turn" })
      g:modifyStat(b[1], { atk = half }, { duration = "end_turn" })
    end,
  }
end)
