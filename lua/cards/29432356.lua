-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29432356, "Zefraath", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "zefra" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
