-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12678601, "Tindangle Dholes", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon it in face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, event = "sent_to_grave", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "tindangle" }, exclude = "tindangle dholes" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
