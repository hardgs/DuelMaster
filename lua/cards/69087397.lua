-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69087397, "Floowandereeze and the Advent of Adventure", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Floowandereeze\" monster or \"Floowandereeze\" Field Spell from your Deck to your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "floowandereeze" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
