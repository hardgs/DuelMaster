-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54031490, "Shien's Smoke Signal", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 Level 3 or lower \"Six Samurai\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "six samurai" }, levelMax = 3, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
