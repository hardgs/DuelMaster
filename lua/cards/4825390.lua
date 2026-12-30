-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4825390, "Ichiroku's Ledger Book", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "banish them until the End Phase", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
