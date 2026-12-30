-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3868277, "TGX3-DX2", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "draw 2 cards.", target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "t.g." } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
