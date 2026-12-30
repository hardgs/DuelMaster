-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53100061, "X-Saber Axel", function(c)
  c:ignition{ range = { "monster" }, description = "draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "both", kind = "monster", faceUp = true, names = { "saber" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
