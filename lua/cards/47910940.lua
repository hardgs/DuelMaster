-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47910940, "Marincess Great Bubble Reef", function(c)
  c:ignition{ range = { "monster" }, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:trigger{ range = { "banished" }, description = "This card gains 600 ATK for each, until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "banished" }) end, mandatory = true, event = "banished", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 600, def = 0, dur = "permanent" }) end }
end)
