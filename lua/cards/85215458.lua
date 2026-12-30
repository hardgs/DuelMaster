-- GENERATED from src/game/scripts/gen/85215458.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(85215458, "Blackwing - Kalut the Moon Shadow", function(c)
  c:quick{
    range = { "hand" },
    description = "Send this card from your hand to the GY: 1 matching monster you control gains 1400 ATK until the end of this turn.",
    condition = function(g) return (#g:monsters(g.player) > 0) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Boost 1 monster" })
      if truthy(#ts) then
        g:modifyStat(ts[1], { atk = 1400 }, { duration = "end_turn" })
      end
    end,
  }
end)
