-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36693940, "Designer Frightfur", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it, and if you do, it can be treated as a \"Frightfur\" monster for a Fusion Summon.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "edge imp" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
