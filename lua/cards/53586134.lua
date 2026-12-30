-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53586134, "Bubble Blaster", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy this card instead, and make the Battle Damage to the controller of the equipped monster 0.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
