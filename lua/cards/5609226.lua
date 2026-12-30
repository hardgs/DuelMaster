-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5609226, "Tuner's Barrier", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "That monster cannot be destroyed by battle or by card effects, until the End Phase of the next turn.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_effect", dur = "end_turn", both = false }) end }
end)
