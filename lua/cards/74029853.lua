-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74029853, "Golden Bamboo Sword", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 2 cards.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "spelltrap", who = "both", kind = "spell", names = { "bamboo sword" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
