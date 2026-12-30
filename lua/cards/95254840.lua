-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95254840, "Last Minute Cancel", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Change all monsters you control to Defense Position.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "defense" }) end }
end)
