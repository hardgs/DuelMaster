-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82685480, "Rage of Kairyu-Shin", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy them, and if you do, the zones they were in cannot be used until the end of the next turn.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 5, max = 5 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", attribute = "WATER" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
