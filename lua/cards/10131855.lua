-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10131855, "Dark World Brainwashing", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "return it to the hand, and if you do, the activated effect becomes \"Discard 1 random card from your opponent's hand\".", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", attribute = "DARK", names = { "dark world" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
