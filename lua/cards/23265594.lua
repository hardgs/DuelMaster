-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23265594, "Heavy Mech Support Platform", function(c)
  c:ignition{ range = { "monster" }, description = "Unequip this card and Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Machine" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack", unequip = true }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
