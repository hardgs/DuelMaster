-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33909817, "Sylvan Princessprite", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "sylvan" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
