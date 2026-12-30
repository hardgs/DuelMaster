-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22866836, "Spin Turn", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, destroy that opponent's monster.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", pos = "attack", race = "Machine", attribute = "EARTH", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
