-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9251497, "Kingyo Sukui", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add it to your hand, and if you do, shuffle the target into the Deck.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
