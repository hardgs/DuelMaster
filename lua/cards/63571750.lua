-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63571750, "Pharaoh's Treasure", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send it to the GY", condition = function(g) return kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
  c:activate{ description = "add that target to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", exclude = "this card" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
