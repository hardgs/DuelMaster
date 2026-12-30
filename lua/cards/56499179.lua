-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56499179, "Genro Ryu-Ge Hakva", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card from your hand;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "hand" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Wyrm", names = { "ryu-ge realm - wyrm winds" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "banished" }, description = "You can Special Summon this banished card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
