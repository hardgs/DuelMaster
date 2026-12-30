-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41952656, "Imairuka", function(c)
  c:trigger{ range = { "grave" }, description = "Send the top card of your Deck to the GY, then, if it is a WATER monster", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
