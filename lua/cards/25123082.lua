-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25123082, "Spellbook of Power", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"Spellbook\" Spell from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Spellcaster" } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "spellbook" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
