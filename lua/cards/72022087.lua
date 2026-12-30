-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72022087, "Liberty at Last!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "shuffle those targets into the Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
