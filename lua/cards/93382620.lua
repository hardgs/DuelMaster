-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93382620, "Rope of Life", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it, and if you do, it gains 800 ATK.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
