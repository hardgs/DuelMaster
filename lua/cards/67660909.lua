-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67660909, "Priestess of the Ashened City", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Ashened\" card from your Deck to your hand, except \"Priestess of the Ashened City\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ashened" }, exclude = "priestess of the ashened city" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
