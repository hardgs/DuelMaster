-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59374259, "Furtive Techniques Fur Hire, Fur All Your Ultimate Moves", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, names = { "fur hire" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
