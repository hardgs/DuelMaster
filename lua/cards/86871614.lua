-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86871614, "Cloning", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Clone Token\", with the same original Type, Attribute, Level, ATK, and DEF as that target.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "any", names = { "clone token" }, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
