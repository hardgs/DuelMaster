-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20417688, "Stars Align across the Milky Way", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add 1 Ritual Monster with the same Level but a different name from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", isRitual = true, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
