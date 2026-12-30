-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39967326, "Revival of the Immortals", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it, but it cannot declare an attack this turn", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "earthbound immortal" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "noBattleDamage", who = "opponent" }) end }
end)
