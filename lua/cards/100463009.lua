-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100463009, "High Speed Aria", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "send 1 card from your hand to the GY;", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:activate{ description = "Special Summon it to your field.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
