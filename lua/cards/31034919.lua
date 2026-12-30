-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31034919, "Mad Reloader", function(c)
  c:trigger{ range = { "grave" }, description = "Send 2 cards from your hand to the GY", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
