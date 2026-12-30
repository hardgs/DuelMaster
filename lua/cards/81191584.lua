-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81191584, "Recurring Nightmare", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add those targets to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", attribute = "DARK" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
