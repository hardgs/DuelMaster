-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89027418, "Imposter Shift", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish 1 monster from your GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "EARTH", names = { "imposter token" }, atk = 800, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
