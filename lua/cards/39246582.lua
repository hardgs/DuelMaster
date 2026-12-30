-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39246582, "Fluffal Dog", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Edge Imp Sabres\" or 1 \"Fluffal\" monster from your Deck to your hand, except \"Fluffal Dog\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "edge imp sabres" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
