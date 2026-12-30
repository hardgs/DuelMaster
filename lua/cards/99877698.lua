-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99877698, "Gravekeeper's Cannonholder", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 \"Gravekeeper's\" monster, except \"Gravekeeper's Cannonholder\";", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "gravekeeper's" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 700, who = "opponent" }) end }
end)
