-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73271204, "Recardination", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add it to your hand", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "flower cardian" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 \"Flower Cardian\" monster from your hand, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "flower cardian" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
