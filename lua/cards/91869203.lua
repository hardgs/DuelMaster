-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91869203, "Amazoness Archer", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 2 monsters;", cost = function(g) if kit.pay(g, { op = "tribute", n = 2, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 1200, who = "opponent" }) end }
end)
