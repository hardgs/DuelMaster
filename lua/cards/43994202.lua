-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43994202, "Subsurface Stage Divers", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can add 3 monsters with the same name as each other from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", isToken = true }, n = { min = 3, max = 3 } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", exclude = "deck" }, n = { min = 3, max = 3 } }, reveal = true }) end }
end)
