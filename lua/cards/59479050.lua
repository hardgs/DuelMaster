-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59479050, "Number 71: Rebarian Shark", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon it, and if you do, attach 1 material from this card to it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "number" }, exclude = "number 71: rebarian shark", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
