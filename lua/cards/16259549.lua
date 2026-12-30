-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16259549, "Number 49: Fortune Tune", function(c)
  c:trigger{ range = { "monster" }, description = "Gain 500 Life Points.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be targeted by card effects." }
end)
