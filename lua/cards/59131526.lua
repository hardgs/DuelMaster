-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59131526, "Aqua Chorus Round", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can add up to 2 cards with the same name as that banished card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", exclude = "deck" }, n = { min = 0, max = 2 } }, reveal = true }) end }
end)
