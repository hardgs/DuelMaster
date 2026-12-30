-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51831560, "Gem-Knight Nepyrim", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Gem-Knight\" card from your Deck to your hand, except \"Gem-Knight Nepyrim\", also any effect damage your opponent takes during the Main Phase this turn is halved.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gem-knight" }, exclude = "gem-knight nepyrim" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY, and if you do, Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
