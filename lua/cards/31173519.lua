-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31173519, "Rai Rider", function(c)
  c:ignition{ range = { "monster" }, description = "That monster cannot attack while it is face-up on the field.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
