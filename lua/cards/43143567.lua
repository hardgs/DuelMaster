-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43143567, "Fallen Angel of the Golden Land", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Eldlich\" monster from your Deck, Extra Deck, or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "eldlich" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
