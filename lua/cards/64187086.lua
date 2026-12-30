-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64187086, "Earthbound Immortal Revival", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "add those targets to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "earthbound immortal" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
