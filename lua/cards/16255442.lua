-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16255442, "Beckoning Light", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add 1 LIGHT monster from your GY to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "LIGHT", exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
