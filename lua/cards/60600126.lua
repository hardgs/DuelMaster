-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60600126, "Cyber Emergency", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 LIGHT Machine monster that cannot be Normal Summoned/Set, or 1 \"Cyber Dragon\" monster, from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", attribute = "LIGHT", names = { "cyber dragon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "You can discard 1 card;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
