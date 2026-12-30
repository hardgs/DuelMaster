-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45869829, "Quick Booster", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle that target into the Deck.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "quick booster" }, exclude = "quick booster" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 Quick-Play Spell from your Deck to your hand, except \"Quick Booster\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "quick booster" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
