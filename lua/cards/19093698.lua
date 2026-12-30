-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19093698, "Moissa Wight", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Skull Servant\" or 1 card that mentions it from your Deck to your hand, except \"Moissa Wight\", also you cannot Special Summon for the rest of this turn, except Zombie monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Zombie", names = { "skull servant" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
