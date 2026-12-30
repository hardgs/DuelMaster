-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47482043, "Ancient Gear Reborn", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it, and if you do, it gains 200 ATK (even if this card leaves the field).", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "ancient gear" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
