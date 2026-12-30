-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18013090, "Nitro Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "change that target to Attack Position, then this card can make a second attack in a row, on that monster.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, pos = "defense" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "attack" }) end }
end)
