-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82428674, "Cybernetic Overflow", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add 1 \"Cyber\" Spell/Trap from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed" } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "cyber" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
