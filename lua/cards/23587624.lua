-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23587624, "A Wild Monster Appears!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "also shuffle it into the Deck during your opponent's next End Phase.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
