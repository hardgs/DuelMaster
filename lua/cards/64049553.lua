-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64049553, "Raidraptor - Roost", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"Raidraptor\" Spell/Trap from your Deck to your hand, except \"Raidraptor - Roost\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "raidraptor" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "raidraptor" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
