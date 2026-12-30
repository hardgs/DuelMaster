-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78748366, "Void Vanishment", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "void" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "You can send this card to the Graveyard;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
