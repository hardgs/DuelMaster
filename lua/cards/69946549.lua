-- GENERATED from src/game/scripts/gen/69946549.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(69946549, "Predaplant Dragostapelia", function(c)
  c:quick{
    description = "Once per turn: target 1 face-up opponent monster; place a Predator Counter on it (its effects are negated while it has one - approximation).",
    condition = function(g) return (#g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end) > 0) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Place a Predator Counter" })
      if truthy(#ts) then
        g:addProp(ts[1], "negated_effects", { duration = "end_turn" })
      end
    end,
  }
end)
