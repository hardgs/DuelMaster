-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87902575, "Future Visions", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "banish it.", condition = function(g) return kit.check_cond(g, { t = "event", event = "summoned" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
