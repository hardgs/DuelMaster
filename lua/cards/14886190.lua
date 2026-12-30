-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14886190, "Virtual World City - Kauwloon", function(c)
  c:ignition{ range = { "monster" }, description = "Send the top 3 cards of your Deck to the GY.", operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon up to 4 \"Virtual World\" monsters with different names from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "virtual world" } }, n = { min = 0, max = 4 } }, pos = "attack" }) end }
end)
