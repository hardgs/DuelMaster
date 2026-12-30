-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79569173, "Seismic Shockwave", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy this card during your 3rd Standby Phase after activation.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:activate{ description = "add that target to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Dinosaur" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
