-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29071332, "Armory Arm", function(c)
  c:ignition{ range = { "monster" }, description = "Unequip this card and Special Summon it in Attack Position.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack", unequip = true }) end }
end)
