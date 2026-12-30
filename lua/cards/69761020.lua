-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69761020, "S-Force Showdown", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"S-Force\" monster from your hand in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "s-force" } }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
  c:activate{ range = { "hand" }, description = "add it to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "s-force" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
