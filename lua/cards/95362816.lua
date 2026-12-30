-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95362816, "Elemental HERO Lady Heat", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 200 damage to your opponent for each face-up \"Elemental HERO\" monster you control.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
