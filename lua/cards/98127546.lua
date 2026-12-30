-- GENERATED from src/game/scripts/gen/98127546.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(98127546, "Underworld Goddess of the Closed World", function(c)
  c:ignition{
    description = "Negate the effects of all face-up opponent monsters (end of turn approximation).",
    condition = function(g) return (#g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end) > 0) end,
    limit = { count = 1 },
    operation = function(g)
      for _, m in ipairs(g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end)) do
        g:addProp(m, "negated_effects", { duration = "end_turn" })
      end
    end,
  }
end)
