-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19302550, "D/D Savant Newton", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard this card", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", attribute = "DARK", names = { "d/d" }, exclude = "d/d savant newton" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
