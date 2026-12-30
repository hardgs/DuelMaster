-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56916805, "Energy Drain", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "it gains 200 ATK/DEF for each card your opponent currently has in their hand, until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 200, def = 200, dur = "permanent" }) end }
end)
