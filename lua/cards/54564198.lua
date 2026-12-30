-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54564198, "Monster Rebirth", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon that monster to your field.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
