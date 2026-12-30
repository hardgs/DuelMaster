-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47077697, "Urubonus, the Avatar of Malice", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 Reptile monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Reptile" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
