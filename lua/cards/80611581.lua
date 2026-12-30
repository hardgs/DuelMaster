-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80611581, "Floowandereeze & Empen", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Floowandereeze\" Spell/Trap from your Deck to your hand, then immediately after this effect resolves", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "floowandereeze" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
