-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19504025, "Enneacraft Reset", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can negate the effects of face-up cards your opponent controls, up to the number of cards in your Pendulum Zones, instead.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
