-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71069715, "D/D Reroll", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your Graveyard", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "d/d" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
