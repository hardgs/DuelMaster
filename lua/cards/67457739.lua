-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67457739, "Sinful Spoils Struggle", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy them.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster", names = { "sinful spoils" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
