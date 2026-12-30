-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6713443, "Ultimate Fire Formation - Seito", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon as many \"Fire Fist\" monsters as possible from your Graveyard", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "FIRE", names = { "fire fist" } }, n = { min = 1, max = 99 } }, pos = "attack" }) end }
end)
