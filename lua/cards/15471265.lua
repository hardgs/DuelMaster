-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15471265, "Berserker Crush", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Banish 1 monster from your GY", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
