-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49479374, "Quick Charger", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 2 Level 4 or lower \"Batteryman\" monsters from your Graveyard to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "batteryman" }, levelMax = 4, exclude = "graveyard" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
