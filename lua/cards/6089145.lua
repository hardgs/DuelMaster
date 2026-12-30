-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6089145, "Clear Wall", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 monster that mentions \"Clear World\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "clear world" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
