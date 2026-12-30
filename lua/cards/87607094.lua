-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87607094, "Borrel Reboot", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the activation, and if you do, Set that card face-down on your opponent's field, but it cannot be activated this turn.", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
