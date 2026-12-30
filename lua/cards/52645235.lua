-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52645235, "Epurrely Happiness", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Purrely\" card from your Deck to your hand, also, if this card has \"Purrely Happy Memory\" as material", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "purrely" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
