-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51630558, "Advance Draw", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 face-up Level 8 or higher monster you control;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", faceUp = true, levelMin = 8 } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
