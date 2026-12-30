-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20802187, "Spirit Converter", function(c)
  c:ignition{ range = { "monster" }, description = "add those targets to your hand.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Thunder", attribute = "LIGHT", level = 4 } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
