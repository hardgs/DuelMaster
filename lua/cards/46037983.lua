-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46037983, "Paces, Light of the Ghoti", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card you control;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "field" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Fish", attribute = "LIGHT", names = { "paces, light of the ghoti" }, exclude = "paces, light of the ghoti" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "banished" }, description = "You can Special Summon this banished card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
