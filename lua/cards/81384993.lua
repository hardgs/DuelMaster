-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81384993, "Malefic Divide", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it, ignoring its Summoning conditions, but its effects are negated", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "malefic" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
