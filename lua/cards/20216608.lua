-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20216608, "Tilted Try", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:trigger{ range = { "spell" }, description = "send this card to the GY", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, event = "drawn", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
