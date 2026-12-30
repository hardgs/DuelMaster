-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29876299, "Megalith Anastasis", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "megalith" }, levelMax = 4, exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
