-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35818851, "Shiranui Samurai", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "this card gains 600 ATK, and if it does", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 600, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "banished" }, description = "add it to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "shiranui" }, exclude = "shiranui samurai" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
