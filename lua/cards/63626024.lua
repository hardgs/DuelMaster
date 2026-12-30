-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63626024, "Ninjitsu Art of Mirage-Transformation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it to your field.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "send that monster to the GY.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
