-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2390019, "Ojamassimilation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish this card from your GY", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "ojama" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
