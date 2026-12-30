-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16598965, "Stained Glass of Light & Dark", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can draw 3 cards", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 3, who = "me" }) kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "any" }, n = { min = 2, max = 2 } }, pos = "bottom" }) end }
end)
