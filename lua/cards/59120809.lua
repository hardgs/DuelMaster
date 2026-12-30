-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59120809, "Scareclaw Tri-Heart", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon it", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "scareclaw" }, level = 3 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "scareclaw" }, exclude = "scareclaw" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
