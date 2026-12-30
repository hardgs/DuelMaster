-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52140003, "Explosive Urchin", function(c)
  c:trigger{ description = "Inflict 1000 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
