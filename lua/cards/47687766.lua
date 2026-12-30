-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47687766, "Geargiauger", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 4 EARTH Machine-Type monster from your Deck to your hand, except \"Geargiauger\", also you cannot declare attacks, nor Special Summon monsters except Machine-Type monsters, for the rest of this turn.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", attribute = "EARTH", names = { "geargiauger" }, exclude = "deck", level = 4 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
