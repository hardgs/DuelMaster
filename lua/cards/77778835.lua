-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77778835, "Hysteric Party", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon as many copies of \"Harpie Lady\" as possible from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "harpie lady" } }, n = { min = 1, max = 99 } }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "destroy those monsters.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
