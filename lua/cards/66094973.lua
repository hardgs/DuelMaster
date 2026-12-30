-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66094973, "Transforming Sphere", function(c)
  c:ignition{ range = { "monster" }, description = "discard 1 card and equip that target to this card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, pos = "defense" } }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
