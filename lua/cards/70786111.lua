-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70786111, "Stonehenge", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it in Attack Position", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", atk = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "destroy that monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
