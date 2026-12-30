-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98494543, "Magical Stone Excavation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 2 cards", operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "add it to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
