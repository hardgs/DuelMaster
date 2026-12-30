-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16278116, "Dragon's Bind", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "left_field" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
