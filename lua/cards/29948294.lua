-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29948294, "Branded in High Spirits", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, add 1 \"Fallen of Albaz\", or 1 monster that mentions it, from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fallen of albaz" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
