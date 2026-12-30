-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13567610, "Carnot the Eternal Machine", function(c)
  c:trigger{ range = { "grave" }, description = "Shuffle this card into the Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
end)
