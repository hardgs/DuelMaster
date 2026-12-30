-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6767771, "Tearlaments Scream", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can send the top 3 cards of your Deck to the GY, also, for the rest of this turn, all monsters your opponent controls lose 500 ATK.", operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Tearlaments\" Trap from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "tearlaments" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
