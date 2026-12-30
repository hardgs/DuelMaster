-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77590412, "Puppet Rook", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to Defense Position", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "send this card from the field to the GY, and if you do, Special Summon that monster", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Warrior", attribute = "EARTH", levelMin = 6 } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
