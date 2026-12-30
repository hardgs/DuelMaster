-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35479109, "Double Dust Tornado Twins", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "return this card to the hand, along with as many of those Set cards as possible (min. 1)", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
