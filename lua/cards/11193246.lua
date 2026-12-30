-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11193246, "Lunalight Reincarnation Dance", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add up to 2 \"Lunalight\" monsters from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "lunalight" }, exclude = "deck" }, n = { min = 0, max = 2 } }, reveal = true }) end }
end)
