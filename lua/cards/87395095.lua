-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87395095, "Half Slice of Nickeline", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 4 or lower Rock monster from your Deck to your hand, except \"Half Slice of Nickeline\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Rock", names = { "half slice of nickeline" }, exclude = "deck", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
