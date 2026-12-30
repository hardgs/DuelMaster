-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9852718, "Break Away", function(c)
  c:trigger{ description = "end the Battle Phase, then face-up monsters currently on the field have their effects negated until the end of this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "opponent" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
