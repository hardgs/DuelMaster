-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48049769, "Thunder Sea Horse", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Thunder", attribute = "LIGHT", level = 4, atkMax = 1600, exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
