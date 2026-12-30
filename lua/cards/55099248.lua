-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55099248, "Naturia Strawberry", function(c)
  c:ignition{ range = { "monster" }, description = "this card gains 100 ATK x the Level of that monster, until the End Phase.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 100, def = 0, dur = "permanent" }) end }
end)
