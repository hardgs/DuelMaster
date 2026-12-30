-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86445415, "Red Gadget", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Yellow Gadget\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "yellow gadget" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
