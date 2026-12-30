-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54407825, "Earthshattering Event", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle it into the Deck, also neither player can send cards from the Deck to the Graveyard for the rest of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
