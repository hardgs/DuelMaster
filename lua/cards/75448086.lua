-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75448086, "Generaider Boss Quest", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, add up to 2 \"Generaider\" Spells/Traps with different names from each other from your Deck to your hand, except \"Generaider Boss Quest\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "generaider" }, exclude = "deck" }, n = { min = 0, max = 2 } }, reveal = true }) end }
end)
