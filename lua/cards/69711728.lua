-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69711728, "Metalfoes Combination", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "metalfoes" }, isFusion = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:activate{ description = "You can add 1 \"Metalfoes\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "metalfoes" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
