-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81743801, "Mighty Dino King Rex", function(c)
  c:ignition{ range = { "monster" }, description = "It can make a second attack during this Battle Phase.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "destroy them.", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
