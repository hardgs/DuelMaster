-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93509766, "Kyoro Ryu-Ge Kaiva", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 \"Ryu-Ge Realm - Dino Domains\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ryu-ge realm - dino domains" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "destroy them.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
