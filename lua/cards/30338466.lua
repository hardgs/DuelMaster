-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30338466, "Bujin Regalia - The Sword", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add that target to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "bujin" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:activate{ description = "send that target to the Graveyard.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "bujin" } } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
