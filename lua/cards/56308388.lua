-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56308388, "Time Thief Winder", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from an Xyz Monster you control;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Time Thief\" card from your Deck to your hand, except \"Time Thief Winder\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "time thief" }, exclude = "time thief winder" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
