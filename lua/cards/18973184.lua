-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18973184, "Branded Lost", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "also your opponent cannot activate cards or effects when a monster is Fusion Summoned this way.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Fallen of Albaz\", or 1 monster that mentions it, from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fallen of albaz" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
