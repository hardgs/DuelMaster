-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94886282, "Charge of the Light Brigade", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send the top 3 cards of your Deck to the Graveyard;", operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "lightsworn" }, levelMax = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
