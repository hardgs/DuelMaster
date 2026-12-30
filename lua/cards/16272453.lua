-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16272453, "Armor Ninjitsu Art of Alchemy", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "ninjitsu art" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
