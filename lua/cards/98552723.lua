-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98552723, "Restoration of the Monarchs", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it in Defense Position, but negate its effects", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
  c:trigger{ range = { "spell" }, description = "destroy that monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
