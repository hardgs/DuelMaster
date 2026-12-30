-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96704974, "Boogie Trap", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 2 cards", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "Set that target.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
end)
