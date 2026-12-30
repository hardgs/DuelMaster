-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80326401, "Wishes for Eyes of Blue", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "LIGHT", names = { "blue-eyes white dragon" }, exclude = "deck", level = 1, typeInc = "Tuner" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
