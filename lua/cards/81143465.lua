-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81143465, "Tragic Twin Twined Jewels", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy the equipped monster, and if you destroyed at least one of them, you take damage equal to their combined original ATK.", condition = function(g) return kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "equipped" } }) end }
end)
