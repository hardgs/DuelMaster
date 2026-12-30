-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99013397, "Gladiator Beast's Battle Halberd", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return this card to your hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
