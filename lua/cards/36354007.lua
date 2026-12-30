-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36354007, "Gilford the Lightning", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 3 monsters to Tribute Summon (but not Set) this card.", cost = function(g) if kit.pay(g, { op = "tribute", n = 3, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
