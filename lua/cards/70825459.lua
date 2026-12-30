-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70825459, "Trap Tracks", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it, and if you do, Set 1 Normal Trap directly from your Deck, except \"Trap Tracks\".", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
