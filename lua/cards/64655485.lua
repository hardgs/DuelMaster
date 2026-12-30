-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64655485, "Elemental HERO Brave Neos", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Spell/Trap from your Deck to your hand that specifically lists the card \"Elemental HERO Neos\" in its text.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "elemental hero neos" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
