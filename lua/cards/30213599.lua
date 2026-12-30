-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30213599, "Gravekeeper's Descendant", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 other face-up \"Gravekeeper's\" monster to target 1 card your opponent controls;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", faceUp = true, names = { "gravekeeper's" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
