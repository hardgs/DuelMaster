-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25955749, "Sky Striker Maneuver - Jamming Waves!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy it, then, if you have 3 or more Spells in your GY", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 0, max = 0 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
