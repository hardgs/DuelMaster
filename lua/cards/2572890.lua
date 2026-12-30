-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2572890, "Majespecter Tempest", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 WIND Spellcaster-Type monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Spellcaster", attribute = "WIND" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
