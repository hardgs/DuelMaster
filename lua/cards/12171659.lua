-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12171659, "Zeradias, Herald of Heaven", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 \"The Sanctuary in the Sky\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "the sanctuary in the sky" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
