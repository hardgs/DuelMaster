-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23848752, "Heroic Champion - Jarngreipr", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 2 materials from this card", cost = function(g) if kit.pay(g, { op = "detach", n = 2 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Warrior", level = 4 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
