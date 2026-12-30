-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43147039, "Photon Vanisher", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Galaxy-Eyes Photon Dragon\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "galaxy-eyes photon dragon" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
