-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65659181, "Vylon Polytope", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon them in face-up Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "vylon" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
