-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56294501, "Junk Sleep", function(c)
  c:activate{ description = "You can change all monsters you control to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", faceUp = false, pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" }) end }
end)
