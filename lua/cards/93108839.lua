-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93108839, "Number 58: Burner Visor", function(c)
  c:ignition{ range = { "monster" }, description = "Unequip this card and Special Summon it in Attack Position.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, isXyz = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack", unequip = true }) end }
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
