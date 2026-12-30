-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54077752, "Stare of the Snake Hair", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "call of the haunted" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
