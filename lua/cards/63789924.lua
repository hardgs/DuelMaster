-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63789924, "Smoke Grenade of the Thief", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Look at your opponent's hand and discard 1 card from their hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed" } }) end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
