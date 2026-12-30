-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22159429, "Trickstar Magical Laurel", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it and equip it with this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "destroy that monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Trickstar\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "trickstar" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
