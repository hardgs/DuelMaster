-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63300440, "Dragon Shield", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It cannot be destroyed by battle or by card effects.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_effect", dur = "end_turn", both = false }) end }
end)
