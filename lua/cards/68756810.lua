-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68756810, "Cutter Shark", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "add 1 WATER monster from your GY to your hand during the End Phase of this turn, except \"Cutter Shark\".", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "WATER", names = { "cutter shark" }, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
