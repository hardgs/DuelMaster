-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62089826, "True Light", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all monsters you control.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "blue-eyes white dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
