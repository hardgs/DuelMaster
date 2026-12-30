-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91500017, "Toon Bookmark", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Toon World\", or 1 card that specifically lists the card \"Toon World\" in its text, from your Deck to your hand, except \"Toon Bookmark\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "toon world" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
