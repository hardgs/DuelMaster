-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83610035, "Therion \"Lily\" Borea", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Plant", names = { "therion" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "therion" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
