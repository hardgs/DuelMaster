-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68396778, "Faustian Bargain", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "send it to the GY, and if you do, Special Summon 1 Level 4 or lower Normal Monster from your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
