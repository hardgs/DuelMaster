-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53701259, "Awakening of the Sacred Beasts", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Continuous Trap from your GY to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
