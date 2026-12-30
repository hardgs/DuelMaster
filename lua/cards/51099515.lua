-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51099515, "Ghosts From the Past", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Banish 2 monsters from your GY", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 2, max = 2 } } }) end }
end)
