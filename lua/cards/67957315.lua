-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67957315, "Spirit Ryu", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 Dragon monster to the GY;", cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "grave", who = "both", kind = "monster", race = "Dragon" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1000, def = 1000, dur = "permanent" }) end }
end)
