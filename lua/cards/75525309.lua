-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75525309, "Six Style - Dual Wield", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "return those targets to the hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
