-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10807219, "Newbee!", function(c)
  c:trigger{ range = { "monster" }, description = "Add 1 LIGHT Insect monster from your GY to your hand, except \"Newbee!\".", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Insect", attribute = "LIGHT", names = { "newbee!" }, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
