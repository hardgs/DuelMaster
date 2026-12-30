-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67724434, "Double Wild", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 Level 10 monster from your Deck to your hand with the same original Type", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", levelMax = 5 } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", level = 10, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
