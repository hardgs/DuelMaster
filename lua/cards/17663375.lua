-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17663375, "Ancient Gear Wyvern", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Ancient Gear\" card from your Deck to your hand, except \"Ancient Gear Wyvern\", also you cannot Set cards for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ancient gear" }, exclude = "ancient gear wyvern" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
